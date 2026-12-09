use std::collections::BTreeSet;

use brick_clean_domain::api::engine::CleanEngine;
use brick_clean_domain::api::library::{
    CleanAccessLevel, CleanAssetMetadata, CleanCompoundKind, CleanMediaKind, CleanSyncPage,
};
use brick_clean_domain::api::review::{CleanDecision, CleanMediaFilter, CleanQueue};
use brick_engine::sql::params;
use brick_engine::{ExportEnvelope, StorageKey, Store};

use crate::{open, path};

const DAY_S: i64 = 86_400;
const NOW_MS: i64 = 1_765_000_000_000;
const KEY: u8 = 7;

fn meta(index: usize, captured_at_ms: i64) -> CleanAssetMetadata {
    CleanAssetMetadata {
        platform_id: format!("fixture-platform-{index:03}"),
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

fn engine_with(dir: &tempfile::TempDir, items: Vec<CleanAssetMetadata>) -> CleanEngine {
    let engine = open(dir, KEY).unwrap();
    engine
        .sync_library_page(CleanSyncPage {
            generation: 1,
            access: CleanAccessLevel::Full,
            items,
            last: true,
        })
        .unwrap();
    engine
}

fn decide_all(engine: &CleanEngine, values: &[CleanDecision]) -> String {
    let session = engine
        .start_session(CleanQueue::Oldest, CleanMediaFilter::All, Vec::new())
        .unwrap();
    let items = engine.queue_items(session.session_id.clone()).unwrap();
    for (item, value) in items.iter().zip(values) {
        engine
            .record_decision(session.session_id.clone(), item.asset_id.clone(), *value)
            .unwrap();
    }
    session.session_id
}

fn backdate(dir: &tempfile::TempDir, session_id: &str, days: &[i64]) {
    let key = StorageKey::from_bytes(&[KEY; 32]).unwrap();
    let store = Store::open(std::path::Path::new(&path(dir)), &key, &[]).unwrap();
    for (index, day) in days.iter().enumerate() {
        store
            .connection()
            .execute(
                "UPDATE clean_decisions SET recorded_at = ?1 WHERE session_id = ?2 AND sequence = ?3;",
                params![day * DAY_S + 3_600, session_id, i64::try_from(index + 1).unwrap()],
            )
            .unwrap();
    }
}

fn expected_streaks(days: &BTreeSet<i64>, today: i64) -> (u32, u32) {
    let mut longest = 0;
    let mut run = 0;
    let mut previous = None;
    for &day in days {
        run = if previous == Some(day - 1) { run + 1 } else { 1 };
        longest = longest.max(run);
        previous = Some(day);
    }
    let current = match previous {
        Some(last) if last >= today - 1 => run,
        _ => 0,
    };
    (current, longest)
}

struct Lcg(u64);

impl Lcg {
    fn below(&mut self, bound: i64) -> i64 {
        self.0 = self
            .0
            .wrapping_mul(6_364_136_223_846_793_005)
            .wrapping_add(1_442_695_040_888_963_407);
        i64::try_from(self.0 >> 33).unwrap() % bound
    }
}

#[test]
fn streaks_are_the_runs_of_distinct_review_days_and_undone_decisions_do_not_count() {
    let today = NOW_MS / 1_000 / DAY_S;
    let mut rng = Lcg(11);
    for round in 0..8 {
        let dir = tempfile::tempdir().unwrap();
        let count = 24;
        let engine = engine_with(&dir, (0..count).map(|i| meta(i, 1_700_000_000_000)).collect());
        let values = [CleanDecision::Keep, CleanDecision::Skip, CleanDecision::Remove];
        let session = decide_all(&engine, &(0..count).map(|i| values[i % 3]).collect::<Vec<_>>());
        let undone = 1 + usize::try_from(rng.below(4)).unwrap();
        for _ in 0..undone {
            engine.undo_decision(session.clone()).unwrap();
        }
        drop(engine);
        let mut days: Vec<i64> = (0..count).map(|_| today - rng.below(12)).collect();
        if round % 2 == 0 {
            days[0] = today;
        }
        let kept = count - undone;
        for (offset, day) in days[kept..].iter_mut().enumerate() {
            *day = today - 40 - i64::try_from(offset).unwrap();
        }
        backdate(&dir, &session, &days);
        let engine = open(&dir, KEY).unwrap();
        let stats = engine.read_stats(NOW_MS, 0).unwrap();
        let counted: BTreeSet<i64> = days[..kept].iter().copied().collect();
        assert_eq!(
            (stats.current_streak, stats.longest_streak),
            expected_streaks(&counted, today),
            "round {round}"
        );
    }
}

#[test]
fn a_streak_holds_until_a_full_day_passes_without_a_decision() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, (0..3).map(|i| meta(i, 1_700_000_000_000)).collect());
    let session = decide_all(&engine, &[CleanDecision::Keep; 3]);
    drop(engine);
    let today = NOW_MS / 1_000 / DAY_S;
    backdate(&dir, &session, &[today - 3, today - 2, today - 1]);
    let engine = open(&dir, KEY).unwrap();
    assert_eq!(engine.read_stats(NOW_MS, 0).unwrap().current_streak, 3);
    let tomorrow = NOW_MS + DAY_S * 1_000;
    assert_eq!(engine.read_stats(tomorrow, 0).unwrap().current_streak, 0);
    assert_eq!(engine.read_stats(tomorrow, 0).unwrap().longest_streak, 3);
}

#[test]
fn deciding_an_item_of_this_month_moves_it_from_left_to_reviewed_in_the_widget_snapshot() {
    let dir = tempfile::tempdir().unwrap();
    let now = i64::try_from(
        std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .unwrap()
            .as_millis(),
    )
    .unwrap();
    let mut items: Vec<CleanAssetMetadata> = (0..4).map(|i| meta(i, now - i64::try_from(i).unwrap())).collect();
    items.push(meta(9, 1_600_000_000_000));
    let engine = engine_with(&dir, items);
    let before = engine.widget_snapshot(now, 0).unwrap();
    let months = engine.list_months(CleanMediaFilter::All, 0).unwrap();
    let current = months
        .iter()
        .find(|m| m.year == before.year && m.month == before.month)
        .unwrap();
    assert_eq!(before.left, current.left);
    assert_eq!(before.reviewed, 0);
    let session = engine
        .start_session(CleanQueue::Newest, CleanMediaFilter::All, Vec::new())
        .unwrap();
    let first = session.next[0].clone();
    engine
        .record_decision(session.session_id, first.asset_id, CleanDecision::Keep)
        .unwrap();
    let after = engine.widget_snapshot(now, 0).unwrap();
    assert_eq!(after.left + 1, before.left);
    assert_eq!(after.reviewed, 1);
}

#[test]
fn an_export_holds_the_history_and_totals_but_no_platform_ids_or_album_ids() {
    let dir = tempfile::tempdir().unwrap();
    let engine = engine_with(&dir, (0..6).map(|i| meta(i, 1_700_000_000_000)).collect());
    let album: Vec<String> = engine
        .queue_items(
            engine
                .start_session(CleanQueue::Oldest, CleanMediaFilter::All, Vec::new())
                .unwrap()
                .session_id,
        )
        .unwrap()
        .iter()
        .take(2)
        .map(|item| item.platform_id.clone())
        .collect();
    let album_session = engine
        .start_session(
            CleanQueue::Album {
                album_id: "fixture-album-secret".to_owned(),
            },
            CleanMediaFilter::All,
            album,
        )
        .unwrap();
    engine
        .record_decision(
            album_session.session_id.clone(),
            album_session.next[0].asset_id.clone(),
            CleanDecision::Remove,
        )
        .unwrap();
    let batch = engine
        .prepare_batch(album_session.session_id.clone(), None, None)
        .unwrap();
    engine
        .settle_batch(batch.batch_id, batch.platform_ids.clone(), false)
        .unwrap();
    engine
        .set_protected(vec![album_session.next[1].asset_id.clone()], true)
        .unwrap();
    let export = engine.export_data(NOW_MS, 0).unwrap();
    assert_eq!(export.byte_size, u64::try_from(export.json.len()).unwrap());
    assert!(!export.json.contains("fixture-platform"));
    assert!(!export.json.contains("fixture-album"));
    let envelope = ExportEnvelope::from_json(&export.json).unwrap();
    let payload = &envelope.payload;
    assert_eq!(payload["format_version"], 1);
    assert_eq!(payload["written_at_ms"], NOW_MS);
    let stats = engine.read_stats(NOW_MS, 0).unwrap();
    assert_eq!(payload["totals"]["removed"], stats.removed);
    assert_eq!(payload["totals"]["freed_bytes"], stats.freed_bytes);
    assert_eq!(payload["batch_items"].as_array().unwrap().len(), 1);
    assert_eq!(payload["protect_marks"].as_array().unwrap().len(), 1);
    let decided: Vec<&str> = payload["decisions"]
        .as_array()
        .unwrap()
        .iter()
        .map(|d| d["value"].as_str().unwrap())
        .collect();
    assert_eq!(decided, ["remove"]);
}
