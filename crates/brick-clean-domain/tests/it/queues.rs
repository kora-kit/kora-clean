use std::collections::{BTreeMap, BTreeSet};

use brick_clean_domain::api::engine::CleanEngine;
use brick_clean_domain::api::library::{
    CleanAccessLevel, CleanAssetMetadata, CleanCompoundKind, CleanMediaKind, CleanSyncPage,
};
use brick_clean_domain::api::review::{
    CleanAlbumUpdate, CleanDecision, CleanMediaFilter, CleanQueue, CleanQueueItem, CleanSessionSnapshot,
};

use crate::open;

const DAY_MS: i64 = 86_400_000;
const HOUR_MS: i64 = 3_600_000;

fn days_from_civil(year: i64, month: i64, day: i64) -> i64 {
    let y = if month <= 2 { year - 1 } else { year };
    let era = y.div_euclid(400);
    let yoe = y - era * 400;
    let mp = (month + 9) % 12;
    let doy = (153 * mp + 2) / 5 + day - 1;
    let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy;
    era * 146_097 + doe - 719_468
}

fn civil_from_days(days: i64) -> (i64, i64, i64) {
    let z = days + 719_468;
    let era = z.div_euclid(146_097);
    let doe = z - era * 146_097;
    let yoe = (doe - doe / 1460 + doe / 36_524 - doe / 146_096) / 365;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let day = doy - (153 * mp + 2) / 5 + 1;
    let month = if mp < 10 { mp + 3 } else { mp - 9 };
    (
        if month <= 2 {
            yoe + era * 400 + 1
        } else {
            yoe + era * 400
        },
        month,
        day,
    )
}

fn meta(id: &str, captured_at_ms: i64) -> CleanAssetMetadata {
    CleanAssetMetadata {
        platform_id: id.to_owned(),
        media_kind: CleanMediaKind::Photo,
        compound_kind: CleanCompoundKind::Single,
        part_count: 1,
        captured_at_ms,
        pixel_width: 100,
        pixel_height: 100,
        duration_seconds: None,
        byte_size: Some(1_000),
        on_device: true,
        screen_capture: false,
        burst_key: None,
        favourite: false,
    }
}

fn mixed(index: usize) -> CleanAssetMetadata {
    let mut item = meta(
        &format!("m{index:03}"),
        1_700_000_000_000 + i64::try_from(index).unwrap() * DAY_MS,
    );
    match index % 4 {
        1 => item.screen_capture = true,
        3 => {
            item.media_kind = CleanMediaKind::Video;
            item.duration_seconds = Some(30.0);
            item.byte_size = Some(200_000_000 + i64::try_from(index).unwrap());
        }
        _ => {}
    }
    item
}

fn sync(engine: &CleanEngine, generation: i64, items: Vec<CleanAssetMetadata>) {
    for (index, page) in items.chunks(1_000).enumerate() {
        engine
            .sync_library_page(CleanSyncPage {
                generation,
                access: CleanAccessLevel::Full,
                items: page.to_vec(),
                last: (index + 1) * 1_000 >= items.len(),
            })
            .unwrap();
    }
}

fn engine_with(dir: &tempfile::TempDir, items: Vec<CleanAssetMetadata>) -> CleanEngine {
    let engine = open(dir, 7).unwrap();
    sync(&engine, 1, items);
    engine
}

fn start(engine: &CleanEngine, queue: CleanQueue) -> Result<CleanSessionSnapshot, String> {
    engine
        .start_session(queue, CleanMediaFilter::All, Vec::new())
        .map_err(|failure| failure.code)
}

fn queue(engine: &CleanEngine, session: &CleanSessionSnapshot) -> Vec<CleanQueueItem> {
    engine.queue_items(session.session_id.clone()).unwrap()
}

fn platform_ids(items: &[CleanQueueItem]) -> Vec<String> {
    items.iter().map(|item| item.platform_id.clone()).collect()
}

fn queue_ids(engine: &CleanEngine, kind: CleanQueue) -> Vec<String> {
    match start(engine, kind) {
        Ok(session) => platform_ids(&queue(engine, &session)),
        Err(code) => {
            assert_eq!(code, "clean.session.empty_queue");
            Vec::new()
        }
    }
}

fn asset_ids(engine: &CleanEngine) -> BTreeMap<String, String> {
    let session = start(engine, CleanQueue::Oldest).unwrap();
    let ids = queue(engine, &session)
        .into_iter()
        .map(|item| (item.platform_id, item.asset_id))
        .collect();
    engine.close_session(session.session_id).unwrap();
    ids
}

fn decisions(engine: &CleanEngine, session: &str) -> BTreeMap<String, CleanDecision> {
    let tray: BTreeSet<String> = engine
        .tray_items(session.to_owned())
        .unwrap()
        .into_iter()
        .map(|item| item.asset_id)
        .collect();
    let left: BTreeSet<String> = engine
        .queue_items(session.to_owned())
        .unwrap()
        .into_iter()
        .map(|item| item.asset_id)
        .collect();
    let mut all = BTreeMap::new();
    for id in tray {
        all.insert(id, CleanDecision::Remove);
    }
    for id in left {
        all.insert(id, CleanDecision::Undecided);
    }
    all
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
fn protected_items_are_in_no_queue_and_favourites_in_no_single_item_list() {
    let mut rng = Lcg(5);
    for round in 0..6 {
        let dir = tempfile::tempdir().unwrap();
        let mut items: Vec<CleanAssetMetadata> = (0..40).map(mixed).collect();
        for item in &mut items {
            item.favourite = rng.below(4) == 0;
        }
        let favourites: BTreeSet<String> = items
            .iter()
            .filter(|i| i.favourite)
            .map(|i| i.platform_id.clone())
            .collect();
        let engine = engine_with(&dir, items);
        let ids = asset_ids(&engine);
        let protected: BTreeSet<String> = ids.keys().filter(|_| rng.below(3) == 0).cloned().collect();
        engine
            .set_protected(protected.iter().map(|p| ids[p].clone()).collect(), true)
            .unwrap();
        let first = 1_700_000_000_000 + DAY_MS * i64::from(round);
        let queues = [
            CleanQueue::Newest,
            CleanQueue::Oldest,
            CleanQueue::Largest,
            CleanQueue::Month {
                start_ms: first,
                end_ms: first + 30 * DAY_MS,
            },
            CleanQueue::ScreenCaptures,
            CleanQueue::LargeVideos,
        ];
        for kind in queues {
            let listed = queue_ids(&engine, kind.clone());
            assert!(listed.iter().all(|id| !protected.contains(id)), "{kind:?}");
            if matches!(kind, CleanQueue::ScreenCaptures | CleanQueue::LargeVideos) {
                assert!(listed.iter().all(|id| !favourites.contains(id)), "{kind:?}");
            }
        }
        let newest: BTreeSet<String> = queue_ids(&engine, CleanQueue::Newest).into_iter().collect();
        let expected: BTreeSet<String> = ids.keys().filter(|id| !protected.contains(*id)).cloned().collect();
        assert_eq!(newest, expected);
    }
}

#[test]
fn protecting_a_tray_item_returns_it_to_undecided_and_unprotecting_brings_it_back_to_queues() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, (0..6).map(mixed).collect());
    let session = start(&engine, CleanQueue::Oldest).unwrap();
    let target = session.next[0].asset_id.clone();
    engine
        .record_decision(session.session_id.clone(), target.clone(), CleanDecision::Remove)
        .unwrap();
    let outcome = engine.set_protected(vec![target.clone()], true).unwrap();
    assert_eq!((outcome.changed, outcome.left_tray), (1, 1));
    assert!(engine.tray_items(session.session_id.clone()).unwrap().is_empty());
    assert!(queue(&engine, &session).iter().all(|item| item.asset_id != target));
    engine.set_protected(vec![target.clone()], false).unwrap();
    assert!(queue(&engine, &session).iter().any(|item| item.asset_id == target));
    let unknown = engine.set_protected(vec!["nobody".to_owned()], true).unwrap_err();
    assert_eq!(
        (unknown.code.as_str(), unknown.count),
        ("clean.protect.unknown_items", Some(1))
    );
}

#[test]
fn one_undo_reverses_one_bulk_action_exactly() {
    let mut rng = Lcg(9);
    for _ in 0..8 {
        let dir = tempfile::tempdir().unwrap();
        let engine = engine_with(&dir, (0..30).map(mixed).collect());
        let session = start(&engine, CleanQueue::Oldest).unwrap();
        let all: Vec<String> = queue(&engine, &session).into_iter().map(|i| i.asset_id).collect();
        for id in &all {
            if rng.below(3) == 0 {
                engine
                    .record_decision(session.session_id.clone(), id.clone(), CleanDecision::Remove)
                    .unwrap();
            }
        }
        let before = decisions(&engine, &session.session_id);
        let picked: Vec<String> = all.iter().filter(|_| rng.below(2) == 0).cloned().collect();
        let value = [CleanDecision::Keep, CleanDecision::Remove, CleanDecision::Skip][rng.below(3)];
        let bulk = engine
            .record_decisions(session.session_id.clone(), picked.clone(), value)
            .unwrap();
        assert!(bulk.snapshot.can_undo);
        let undone = engine.undo_decision(session.session_id.clone()).unwrap();
        assert_eq!(undone.reversed, u32::try_from(picked.len()).unwrap());
        assert_eq!(decisions(&engine, &session.session_id), before);
    }
}

#[test]
fn a_bulk_action_with_one_locked_item_records_nothing() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, (0..10).map(mixed).collect());
    let session = start(&engine, CleanQueue::Oldest).unwrap();
    let all: Vec<String> = queue(&engine, &session).into_iter().map(|i| i.asset_id).collect();
    engine
        .record_decision(session.session_id.clone(), all[0].clone(), CleanDecision::Remove)
        .unwrap();
    engine.prepare_batch(session.session_id.clone(), None, None).unwrap();
    let before = decisions(&engine, &session.session_id);
    let failure = engine
        .record_decisions(session.session_id.clone(), all.clone(), CleanDecision::Keep)
        .unwrap_err();
    assert_eq!(
        (failure.code.as_str(), failure.count),
        ("clean.decision.items_locked", Some(1))
    );
    assert_eq!(decisions(&engine, &session.session_id), before);
    let too_many: Vec<String> = (0..1_001).map(|i| format!("x{i}")).collect();
    let failure = engine
        .record_decisions(session.session_id.clone(), too_many, CleanDecision::Keep)
        .unwrap_err();
    assert_eq!(failure.code, "clean.decision.too_many_items");
}

#[test]
fn a_batch_of_size_n_holds_the_first_n_tray_items_and_leaves_the_rest_unlocked() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, (0..6).map(mixed).collect());
    let session = start(&engine, CleanQueue::Oldest).unwrap();
    let all: Vec<String> = queue(&engine, &session).into_iter().map(|i| i.asset_id).collect();
    for id in all.iter().rev() {
        engine
            .record_decision(session.session_id.clone(), id.clone(), CleanDecision::Remove)
            .unwrap();
    }
    let tray: Vec<CleanQueueItem> = engine.tray_items(session.session_id.clone()).unwrap();
    let in_order: Vec<String> = tray.iter().map(|i| i.platform_id.clone()).collect();
    let mut decided: Vec<String> = all.iter().rev().cloned().collect();
    decided.dedup();
    assert_eq!(tray.iter().map(|i| i.asset_id.clone()).collect::<Vec<_>>(), decided);
    let t = tray.len();
    for n in 1..=t + 1 {
        let batch = engine
            .prepare_batch(session.session_id.clone(), None, Some(u32::try_from(n).unwrap()))
            .unwrap();
        let held = n.min(t);
        assert_eq!(batch.platform_ids, in_order[..held]);
        assert_eq!(batch.left_count, u32::try_from(t - held).unwrap());
        for item in &tray[held..] {
            engine
                .record_decision(session.session_id.clone(), item.asset_id.clone(), CleanDecision::Remove)
                .unwrap();
        }
        engine.settle_batch(batch.batch_id, Vec::new(), false).unwrap();
        assert_eq!(engine.tray_items(session.session_id.clone()).unwrap().len(), t);
    }
    let failure = engine
        .prepare_batch(session.session_id.clone(), None, Some(0))
        .unwrap_err();
    assert_eq!(failure.code, "clean.batch.invalid_size");
}

#[test]
fn the_this_day_queue_holds_exactly_that_month_and_day_from_earlier_years() {
    let dir = tempfile::tempdir().unwrap();
    let first = days_from_civil(2019, 1, 1);
    let last = days_from_civil(2026, 12, 31);
    let items: Vec<CleanAssetMetadata> = (first..=last)
        .step_by(5)
        .map(|day| meta(&format!("d{day}"), day * DAY_MS + 12 * HOUR_MS))
        .collect();
    let engine = engine_with(&dir, items);
    let leap = days_from_civil(2024, 1, 1);
    for day in (leap..leap + 366).step_by(3).chain([days_from_civil(2024, 2, 29)]) {
        let (_, month, dom) = civil_from_days(day);
        let expected: BTreeSet<String> = (first..=last)
            .step_by(5)
            .filter(|d| {
                let (y, m, dd) = civil_from_days(*d);
                y < 2026 && m == month && dd == dom
            })
            .map(|d| format!("d{d}"))
            .collect();
        let listed: BTreeSet<String> = queue_ids(
            &engine,
            CleanQueue::ThisDay {
                month: u32::try_from(month).unwrap(),
                day: u32::try_from(dom).unwrap(),
                year: 2026,
                offset_minutes: 0,
            },
        )
        .into_iter()
        .collect();
        assert_eq!(listed, expected, "{month}-{dom}");
    }
}

#[test]
fn the_this_day_queue_uses_the_given_time_zone() {
    let dir = tempfile::tempdir().unwrap();
    let late = days_from_civil(2023, 6, 14) * DAY_MS + 23 * HOUR_MS + 30 * 60_000;
    let engine = engine_with(&dir, vec![meta("late", late)]);
    let on = |month, day, offset_minutes| {
        queue_ids(
            &engine,
            CleanQueue::ThisDay {
                month,
                day,
                year: 2026,
                offset_minutes,
            },
        )
    };
    assert_eq!(on(6, 14, 0), vec!["late".to_owned()]);
    assert!(on(6, 14, 60).is_empty());
    assert_eq!(on(6, 15, 60), vec!["late".to_owned()]);
}

#[test]
fn an_album_queue_holds_its_available_members_in_album_order_and_closes_when_the_album_is_gone() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, (0..8).map(mixed).collect());
    let members = vec![
        "m005".to_owned(),
        "m001".to_owned(),
        "elsewhere".to_owned(),
        "m006".to_owned(),
    ];
    let album = CleanQueue::Album {
        album_id: "album-1".to_owned(),
    };
    let session = engine
        .start_session(album.clone(), CleanMediaFilter::All, members)
        .unwrap();
    assert_eq!(platform_ids(&queue(&engine, &session)), ["m005", "m001", "m006"]);
    let refreshed = engine
        .resume_session(
            session.session_id.clone(),
            CleanAlbumUpdate::Members(vec!["m002".to_owned()]),
        )
        .unwrap();
    assert_eq!(platform_ids(&queue(&engine, &refreshed)), ["m002"]);
    let gone = engine
        .resume_session(session.session_id.clone(), CleanAlbumUpdate::Gone)
        .unwrap_err();
    assert_eq!(gone.code, "clean.session.album_not_found");
    assert_eq!(
        engine
            .resume_session(session.session_id, CleanAlbumUpdate::Unchanged)
            .unwrap_err()
            .code,
        "clean.session.closed"
    );
    let empty = engine
        .start_session(album, CleanMediaFilter::All, vec!["elsewhere".to_owned()])
        .unwrap_err();
    assert_eq!(empty.code, "clean.session.empty_queue");
}

#[test]
fn skipped_items_stay_set_aside_until_decided_keep_or_remove() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, (0..8).map(mixed).collect());
    let newest = start(&engine, CleanQueue::Newest).unwrap();
    let oldest = start(&engine, CleanQueue::Oldest).unwrap();
    let all: Vec<String> = queue(&engine, &newest).into_iter().map(|i| i.asset_id).collect();
    engine
        .record_decision(newest.session_id.clone(), all[0].clone(), CleanDecision::Skip)
        .unwrap();
    engine
        .record_decision(oldest.session_id.clone(), all[1].clone(), CleanDecision::Skip)
        .unwrap();
    engine
        .record_decision(oldest.session_id.clone(), all[2].clone(), CleanDecision::Keep)
        .unwrap();
    let aside = start(&engine, CleanQueue::SetAside).unwrap();
    let held: BTreeSet<String> = queue(&engine, &aside).into_iter().map(|i| i.asset_id).collect();
    assert_eq!(held, [all[0].clone(), all[1].clone()].into_iter().collect());
    engine
        .record_decision(aside.session_id.clone(), all[0].clone(), CleanDecision::Keep)
        .unwrap();
    engine
        .record_decision(aside.session_id.clone(), all[1].clone(), CleanDecision::Skip)
        .unwrap();
    engine.close_session(aside.session_id).unwrap();
    let again = start(&engine, CleanQueue::SetAside).unwrap();
    let held: Vec<String> = queue(&engine, &again).into_iter().map(|i| i.asset_id).collect();
    assert_eq!(held, [all[1].clone()]);
}

#[test]
fn month_counts_list_months_newest_first_with_what_is_left_to_review() {
    let dir = tempfile::tempdir().unwrap();
    let items = vec![
        meta("jan-a", days_from_civil(2025, 1, 3) * DAY_MS),
        meta("jan-b", days_from_civil(2025, 1, 20) * DAY_MS),
        meta("mar", days_from_civil(2025, 3, 9) * DAY_MS),
    ];
    let engine = engine_with(&dir, items);
    let counts = |engine: &CleanEngine| -> Vec<(i32, u32, u32)> {
        engine
            .list_months(CleanMediaFilter::All, 0)
            .unwrap()
            .into_iter()
            .map(|m| (m.year, m.month, m.left))
            .collect()
    };
    assert_eq!(counts(&engine), [(2025, 3, 1), (2025, 1, 2)]);
    let session = start(&engine, CleanQueue::Oldest).unwrap();
    engine
        .record_decision(
            session.session_id,
            session.next[0].asset_id.clone(),
            CleanDecision::Keep,
        )
        .unwrap();
    assert_eq!(counts(&engine), [(2025, 3, 1), (2025, 1, 1)]);
}

#[test]
fn a_changed_favourite_mark_counts_as_a_changed_item() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, (0..4).map(mixed).collect());
    let mut items: Vec<CleanAssetMetadata> = (0..4).map(mixed).collect();
    items[2].favourite = true;
    let counts = engine
        .sync_library_page(CleanSyncPage {
            generation: 2,
            access: CleanAccessLevel::Full,
            items,
            last: true,
        })
        .unwrap();
    assert_eq!((counts.added, counts.changed), (0, 1));
}
