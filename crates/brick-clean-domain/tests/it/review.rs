use std::collections::{BTreeSet, HashMap};

use brick_clean_domain::api::engine::CleanEngine;
use brick_clean_domain::api::library::{
    CleanAccessLevel, CleanAssetMetadata, CleanCompoundKind, CleanMediaKind, CleanSyncPage,
};
use brick_clean_domain::api::review::{
    CleanAlbumUpdate, CleanBatchOutcome, CleanDecision, CleanMediaFilter, CleanQueue, CleanSessionSnapshot,
};

use crate::open;

const DAY_MS: i64 = 86_400_000;
const NOW_MS: i64 = 1_765_000_000_000;

fn item(index: usize, size: Option<i64>) -> CleanAssetMetadata {
    CleanAssetMetadata {
        platform_id: format!("p{index:03}"),
        media_kind: if index % 4 == 3 {
            CleanMediaKind::Video
        } else {
            CleanMediaKind::Photo
        },
        compound_kind: CleanCompoundKind::Single,
        part_count: 1,
        captured_at_ms: 1_700_000_000_000 + i64::try_from(index).unwrap() * DAY_MS,
        pixel_width: 100,
        pixel_height: 100,
        duration_seconds: (index % 4 == 3).then_some(3.0),
        byte_size: size,
        on_device: true,
        screen_capture: false,
        burst_key: None,
        favourite: false,
    }
}

fn size_of(index: usize) -> Option<i64> {
    (!index.is_multiple_of(5)).then(|| 1_000 * i64::try_from(index + 1).unwrap())
}

fn library(items: usize) -> Vec<CleanAssetMetadata> {
    (0..items).map(|i| item(i, size_of(i))).collect()
}

fn sync(engine: &CleanEngine, generation: i64, items: Vec<CleanAssetMetadata>) {
    engine
        .sync_library_page(CleanSyncPage {
            generation,
            access: CleanAccessLevel::Full,
            items,
            last: true,
        })
        .unwrap();
}

fn engine_with(dir: &tempfile::TempDir, items: usize) -> CleanEngine {
    let engine = open(dir, 7).unwrap();
    sync(&engine, 1, library(items));
    engine
}

fn start(engine: &CleanEngine, queue: CleanQueue) -> Result<CleanSessionSnapshot, String> {
    engine
        .start_session(queue, CleanMediaFilter::All, Vec::new())
        .map_err(|failure| failure.code)
}

fn decide(
    engine: &CleanEngine,
    session: &str,
    asset: &str,
    decision: CleanDecision,
) -> Result<CleanSessionSnapshot, String> {
    engine
        .record_decision(session.to_owned(), asset.to_owned(), decision)
        .map_err(|failure| failure.code)
}

fn decide_next(engine: &CleanEngine, snapshot: &CleanSessionSnapshot, decision: CleanDecision) -> CleanSessionSnapshot {
    decide(engine, &snapshot.session_id, &snapshot.next[0].asset_id, decision).unwrap()
}

#[derive(Debug, PartialEq)]
struct View {
    position: u32,
    next: Vec<String>,
    remaining: u32,
    tray: (u32, i64, u32),
    tray_items: BTreeSet<String>,
}

fn view(engine: &CleanEngine, snapshot: &CleanSessionSnapshot) -> View {
    View {
        position: snapshot.position,
        next: snapshot.next.iter().map(|item| item.asset_id.clone()).collect(),
        remaining: snapshot.remaining,
        tray: (
            snapshot.tray.count,
            snapshot.tray.known_bytes,
            snapshot.tray.unknown_size_count,
        ),
        tray_items: tray(engine, &snapshot.session_id),
    }
}

fn tray(engine: &CleanEngine, session: &str) -> BTreeSet<String> {
    engine
        .tray_items(session.to_owned())
        .unwrap()
        .into_iter()
        .map(|item| item.platform_id)
        .collect()
}

fn stats(engine: &CleanEngine) -> (u32, u32, u32, u32, i64, u32) {
    let s = engine.read_stats(NOW_MS, 0).unwrap();
    (
        s.reviewed,
        s.kept,
        s.skipped,
        s.removed,
        s.freed_bytes,
        s.removed_unknown_size,
    )
}

struct Lcg(u64);

impl Lcg {
    fn below(&mut self, bound: usize) -> usize {
        self.0 = self
            .0
            .wrapping_mul(6_364_136_223_846_793_005)
            .wrapping_add(1_442_695_040_888_963_407);
        usize::try_from(self.0 >> 33).unwrap() % bound
    }
}

#[test]
fn prepared_batches_hold_only_items_whose_current_decision_is_remove() {
    for seed in 1..=6 {
        let dir = tempfile::tempdir().unwrap();
        let engine = engine_with(&dir, 24);
        let mut snapshot = start(&engine, CleanQueue::Newest).unwrap();
        let session = snapshot.session_id.clone();
        let mut rng = Lcg(seed);
        let mut history: Vec<(String, CleanDecision)> = Vec::new();
        let mut platform: HashMap<String, String> = HashMap::new();
        for _ in 0..60 {
            match rng.below(6) {
                0 if snapshot.can_undo => {
                    let outcome = engine.undo_decision(session.clone()).unwrap();
                    history.pop();
                    snapshot = outcome.snapshot;
                }
                1 => {
                    let in_tray: Vec<_> = engine.tray_items(session.clone()).unwrap();
                    if let Some(chosen) = in_tray.get(rng.below(in_tray.len().max(1))) {
                        let value = if rng.below(2) == 0 {
                            CleanDecision::Keep
                        } else {
                            CleanDecision::Undecided
                        };
                        history.push((chosen.asset_id.clone(), value));
                        snapshot = decide(&engine, &session, &chosen.asset_id, value).unwrap();
                    }
                }
                _ if !snapshot.next.is_empty() => {
                    let value = [CleanDecision::Keep, CleanDecision::Remove, CleanDecision::Skip][rng.below(3)];
                    let next = snapshot.next[0].clone();
                    platform.insert(next.asset_id.clone(), next.platform_id.clone());
                    history.push((next.asset_id, value));
                    snapshot = decide_next(&engine, &snapshot, value);
                }
                _ => {}
            }
        }
        let mut current: HashMap<&str, CleanDecision> = HashMap::new();
        for (asset, value) in &history {
            current.insert(asset, *value);
        }
        let expected: BTreeSet<String> = current
            .iter()
            .filter(|(_, value)| matches!(value, CleanDecision::Remove))
            .map(|(asset, _)| platform[*asset].clone())
            .collect();
        match engine.prepare_batch(session.clone(), None, None) {
            Ok(batch) => assert_eq!(batch.platform_ids.into_iter().collect::<BTreeSet<_>>(), expected),
            Err(failure) => {
                assert_eq!(failure.code, "clean.batch.empty_tray");
                assert!(expected.is_empty());
            }
        }
    }
}

#[test]
fn n_decisions_then_n_undos_restore_the_previous_state_and_position() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 12);
    let mut snapshot = start(&engine, CleanQueue::Oldest).unwrap();
    snapshot = decide_next(&engine, &snapshot, CleanDecision::Remove);
    snapshot = decide_next(&engine, &snapshot, CleanDecision::Keep);
    let values = [
        CleanDecision::Remove,
        CleanDecision::Skip,
        CleanDecision::Keep,
        CleanDecision::Remove,
    ];
    for n in 1..=8 {
        let before = view(&engine, &snapshot);
        let mut current = snapshot.clone();
        for i in 0..n {
            if i == 3 {
                let first = engine.tray_items(current.session_id.clone()).unwrap()[0]
                    .asset_id
                    .clone();
                current = decide(&engine, &current.session_id, &first, CleanDecision::Undecided).unwrap();
            } else {
                current = decide_next(&engine, &current, values[i % values.len()]);
            }
        }
        for _ in 0..n {
            current = engine.undo_decision(current.session_id.clone()).unwrap().snapshot;
        }
        assert_eq!(view(&engine, &current), before, "n = {n}");
        snapshot = current;
    }
}

#[test]
fn undo_reports_the_decision_it_restored() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 3);
    let snapshot = start(&engine, CleanQueue::Newest).unwrap();
    let asset = snapshot.next[0].asset_id.clone();
    decide(&engine, &snapshot.session_id, &asset, CleanDecision::Remove).unwrap();
    decide(&engine, &snapshot.session_id, &asset, CleanDecision::Keep).unwrap();
    let first = engine.undo_decision(snapshot.session_id.clone()).unwrap();
    assert_eq!(
        (first.item.asset_id.as_str(), first.restored),
        (asset.as_str(), CleanDecision::Remove)
    );
    let second = engine.undo_decision(snapshot.session_id.clone()).unwrap();
    assert!(matches!(second.restored, CleanDecision::Undecided));
    assert!(!second.snapshot.can_undo);
    let third = engine.undo_decision(snapshot.session_id.clone()).map_err(|f| f.code);
    assert_eq!(third.err().as_deref(), Some("clean.decision.nothing_to_undo"));
}

fn tray_of(engine: &CleanEngine, items: usize) -> CleanSessionSnapshot {
    let mut snapshot = start(engine, CleanQueue::Newest).unwrap();
    for _ in 0..items {
        snapshot = decide_next(engine, &snapshot, CleanDecision::Remove);
    }
    decide_next(engine, &snapshot, CleanDecision::Keep)
}

#[test]
fn cancelled_and_failed_settles_change_no_decision_and_no_statistic() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 10);
    let snapshot = tray_of(&engine, 4);
    let before = (view(&engine, &snapshot), stats(&engine));
    for failed in [false, true] {
        let batch = engine.prepare_batch(snapshot.session_id.clone(), None, None).unwrap();
        let result = engine.settle_batch(batch.batch_id, vec![], failed).unwrap();
        assert!(matches!(
            (result.outcome, failed),
            (CleanBatchOutcome::Cancelled, false) | (CleanBatchOutcome::Failed, true)
        ));
        let after = engine
            .resume_session(snapshot.session_id.clone(), CleanAlbumUpdate::Unchanged)
            .unwrap();
        assert_eq!((view(&engine, &after), stats(&engine)), before);
    }
}

#[test]
fn space_freed_is_the_sum_of_known_sizes_of_items_reported_gone() {
    for gone_count in [0, 2, 5] {
        let dir = tempfile::tempdir().unwrap();
        let engine = engine_with(&dir, 10);
        let snapshot = tray_of(&engine, 5);
        let batch = engine.prepare_batch(snapshot.session_id.clone(), None, None).unwrap();
        let gone: Vec<String> = batch.platform_ids.iter().take(gone_count).cloned().collect();
        let sizes: Vec<Option<i64>> = gone
            .iter()
            .map(|id| size_of(id[1..].parse::<usize>().unwrap()))
            .collect();
        let result = engine.settle_batch(batch.batch_id, gone, false).unwrap();
        assert_eq!(result.freed_bytes, sizes.iter().flatten().sum::<i64>());
        assert_eq!(
            result.removed_unknown_size as usize,
            sizes.iter().filter(|s| s.is_none()).count()
        );
        let (_, _, _, removed, freed, unknown) = stats(&engine);
        assert_eq!(
            (removed as usize, freed, unknown),
            (gone_count, result.freed_bytes, result.removed_unknown_size)
        );
    }
}

#[test]
fn items_left_present_return_to_the_tray_unlocked() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 8);
    let snapshot = tray_of(&engine, 4);
    let batch = engine.prepare_batch(snapshot.session_id.clone(), None, None).unwrap();
    let locked = engine.tray_items(snapshot.session_id.clone()).unwrap()[0].clone();
    let refused = decide(&engine, &snapshot.session_id, &locked.asset_id, CleanDecision::Keep);
    assert_eq!(refused.err().as_deref(), Some("clean.decision.item_locked"));
    let result = engine
        .settle_batch(batch.batch_id, batch.platform_ids[..2].to_vec(), false)
        .unwrap();
    assert!(matches!(result.outcome, CleanBatchOutcome::SomeRemoved));
    let rest: BTreeSet<String> = batch.platform_ids[2..].iter().cloned().collect();
    assert_eq!(tray(&engine, &snapshot.session_id), rest);
    let still = engine.tray_items(snapshot.session_id.clone()).unwrap()[0].clone();
    assert!(decide(&engine, &snapshot.session_id, &still.asset_id, CleanDecision::Keep).is_ok());
}

#[test]
fn undo_cannot_cross_a_batch_that_removed_items() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 6);
    let snapshot = tray_of(&engine, 2);
    let batch = engine.prepare_batch(snapshot.session_id.clone(), None, None).unwrap();
    engine.settle_batch(batch.batch_id, batch.platform_ids, false).unwrap();
    let resumed = engine
        .resume_session(snapshot.session_id.clone(), CleanAlbumUpdate::Unchanged)
        .unwrap();
    assert!(!resumed.can_undo);
    let undo = engine.undo_decision(snapshot.session_id.clone()).map_err(|f| f.code);
    assert_eq!(undo.err().as_deref(), Some("clean.decision.nothing_to_undo"));
}

#[test]
fn an_interrupted_commit_settles_after_restart_like_an_uninterrupted_one() {
    let mut results = Vec::new();
    for restart in [false, true] {
        let dir = tempfile::tempdir().unwrap();
        let mut engine = engine_with(&dir, 9);
        let snapshot = tray_of(&engine, 4);
        let batch = engine.prepare_batch(snapshot.session_id.clone(), None, None).unwrap();
        if restart {
            drop(engine);
            engine = open(&dir, 7).unwrap();
        }
        let pending = engine.pending_batches().unwrap();
        assert_eq!(pending.len(), 1);
        assert_eq!(pending[0].platform_ids, batch.platform_ids);
        let gone = pending[0].platform_ids[1..].to_vec();
        let result = engine.settle_batch(pending[0].batch_id.clone(), gone, false).unwrap();
        assert!(engine.pending_batches().unwrap().is_empty());
        results.push((result.removed, result.still_present, result.freed_bytes, stats(&engine)));
    }
    assert_eq!(results[0], results[1]);
}

#[test]
fn a_batch_over_the_request_limit_needs_several_requests_and_settles_once() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 9);
    let snapshot = tray_of(&engine, 7);
    let batch = engine
        .prepare_batch(snapshot.session_id.clone(), Some(3), None)
        .unwrap();
    assert_eq!((batch.count, batch.requests), (7, 3));
    let again = engine
        .prepare_batch(snapshot.session_id.clone(), Some(3), None)
        .map_err(|f| f.code);
    assert_eq!(again.err().as_deref(), Some("clean.batch.already_pending"));
    let result = engine
        .settle_batch(batch.batch_id.clone(), batch.platform_ids.clone(), false)
        .unwrap();
    assert!(matches!(result.outcome, CleanBatchOutcome::AllRemoved));
    let twice = engine
        .settle_batch(batch.batch_id, batch.platform_ids, false)
        .map_err(|f| f.code);
    assert_eq!(twice.err().as_deref(), Some("clean.batch.already_settled"));
}

#[test]
fn a_kept_item_stays_out_of_every_other_open_session() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 3);
    let newest = start(&engine, CleanQueue::Newest).unwrap();
    let kept = newest.next[0].asset_id.clone();
    decide_next(&engine, &newest, CleanDecision::Keep);
    let oldest = start(&engine, CleanQueue::Oldest).unwrap();
    assert_eq!(oldest.remaining, 2);
    assert!(oldest.next.iter().all(|item| item.asset_id != kept));
    engine.close_session(newest.session_id).unwrap();
    let reopened = engine
        .resume_session(oldest.session_id, CleanAlbumUpdate::Unchanged)
        .unwrap();
    assert_eq!(reopened.remaining, 3);
}

#[test]
fn starting_an_open_queue_resumes_it_at_the_same_position_after_restart() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 5);
    let mut snapshot = start(&engine, CleanQueue::Largest).unwrap();
    snapshot = decide_next(&engine, &snapshot, CleanDecision::Skip);
    snapshot = decide_next(&engine, &snapshot, CleanDecision::Remove);
    let before = view(&engine, &snapshot);
    drop(engine);
    let engine = open(&dir, 7).unwrap();
    let again = start(&engine, CleanQueue::Largest).unwrap();
    assert_eq!(again.session_id, snapshot.session_id);
    assert_eq!(view(&engine, &again), before);
}

#[test]
fn the_largest_queue_puts_unknown_sizes_last() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 11);
    let mut snapshot = start(&engine, CleanQueue::Largest).unwrap();
    let mut sizes = Vec::new();
    while let Some(next) = snapshot.next.first() {
        sizes.push(next.byte_size);
        snapshot = decide_next(&engine, &snapshot, CleanDecision::Skip);
    }
    let known: Vec<i64> = sizes.iter().map_while(|size| *size).collect();
    assert!(known.windows(2).all(|pair| pair[0] >= pair[1]));
    assert!(sizes[known.len()..].iter().all(Option::is_none));
    assert_eq!(sizes.len(), 11);
}

#[test]
fn an_empty_queue_is_refused_and_creates_no_session() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 3);
    let far = CleanQueue::Month {
        start_ms: 0,
        end_ms: DAY_MS,
    };
    assert_eq!(start(&engine, far).err().as_deref(), Some("clean.session.empty_queue"));
    assert!(engine.read_stats(NOW_MS, 0).unwrap().sessions.is_empty());
    let backwards = CleanQueue::Month {
        start_ms: DAY_MS,
        end_ms: 0,
    };
    assert_eq!(
        start(&engine, backwards).err().as_deref(),
        Some("clean.session.invalid_queue")
    );
}

#[test]
fn a_month_queue_holds_only_items_captured_in_that_month() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 10);
    let start_ms = 1_700_000_000_000 + 2 * DAY_MS;
    let end_ms = start_ms + 4 * DAY_MS;
    let snapshot = start(&engine, CleanQueue::Month { start_ms, end_ms }).unwrap();
    assert_eq!(snapshot.remaining, 4);
    assert!(
        snapshot
            .next
            .iter()
            .all(|item| (start_ms..end_ms).contains(&item.captured_at_ms))
    );
}

#[test]
fn a_tray_item_that_vanishes_leaves_the_tray_with_a_notice_and_no_error() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 6);
    let snapshot = tray_of(&engine, 3);
    let gone = tray(&engine, &snapshot.session_id).into_iter().next().unwrap();
    let remaining: Vec<_> = library(6).into_iter().filter(|item| item.platform_id != gone).collect();
    sync(&engine, 2, remaining);
    let after = engine
        .resume_session(snapshot.session_id.clone(), CleanAlbumUpdate::Unchanged)
        .unwrap();
    assert_eq!((after.tray.count, after.tray.unavailable_count), (2, 1));
    let batch = engine.prepare_batch(snapshot.session_id, None, None).unwrap();
    assert!(!batch.platform_ids.contains(&gone));
}

#[test]
fn a_closed_session_refuses_decisions_and_a_pending_batch_blocks_closing() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, 4);
    let snapshot = tray_of(&engine, 1);
    let batch = engine.prepare_batch(snapshot.session_id.clone(), None, None).unwrap();
    let blocked = engine.close_session(snapshot.session_id.clone()).map_err(|f| f.code);
    assert_eq!(blocked.err().as_deref(), Some("clean.session.batch_pending"));
    engine.settle_batch(batch.batch_id, vec![], false).unwrap();
    engine.close_session(snapshot.session_id.clone()).unwrap();
    let asset = snapshot.next[0].asset_id.clone();
    let refused = decide(&engine, &snapshot.session_id, &asset, CleanDecision::Keep);
    assert_eq!(refused.err().as_deref(), Some("clean.session.closed"));
}
