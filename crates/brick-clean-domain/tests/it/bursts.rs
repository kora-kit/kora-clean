use std::collections::BTreeSet;

use brick_clean_domain::api::burst::{CleanBurstFrameInput, CleanBurstPicker, CleanBurstPreview};
use brick_clean_domain::api::easy_wins::CleanPixelLayout;
use brick_clean_domain::api::engine::CleanEngine;
use brick_clean_domain::api::library::{
    CleanAccessLevel, CleanAssetMetadata, CleanCompoundKind, CleanMediaKind, CleanSyncPage,
};
use brick_clean_domain::api::review::{CleanAlbumUpdate, CleanDecision, CleanMediaFilter, CleanQueue};

use crate::open;

const SIDE: u32 = 64;

fn item(id: &str, compound_kind: CleanCompoundKind, minute: i64) -> CleanAssetMetadata {
    CleanAssetMetadata {
        platform_id: id.to_owned(),
        media_kind: CleanMediaKind::Photo,
        compound_kind,
        part_count: 1,
        captured_at_ms: 1_700_000_000_000 + minute * 60_000,
        pixel_width: 4_000,
        pixel_height: 3_000,
        duration_seconds: None,
        byte_size: Some(3_000_000),
        on_device: true,
        screen_capture: false,
        burst_key: matches!(compound_kind, CleanCompoundKind::Burst).then(|| format!("key-{id}")),
        favourite: false,
    }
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

fn preview(block: u32) -> CleanBurstPreview {
    let pixels = (0..SIDE * SIDE)
        .map(|i| {
            let (x, y) = (i % SIDE, i / SIDE);
            if block == 0 {
                u8::try_from(x * 2 + y).unwrap()
            } else if ((x / block) + (y / block)).is_multiple_of(2) {
                20
            } else {
                230
            }
        })
        .collect();
    CleanBurstPreview {
        width: SIDE,
        height: SIDE,
        layout: CleanPixelLayout::Grey,
        pixels,
    }
}

fn frame(id: &str, user_picked: bool, block: u32) -> CleanBurstFrameInput {
    CleanBurstFrameInput {
        platform_id: id.to_owned(),
        user_picked,
        captured_at_ms: 1_700_000_000_000,
        pixel_width: 4_000,
        pixel_height: 3_000,
        byte_size: Some(2_000_000),
        preview: Some(preview(block)),
    }
}

fn setup(dir: &tempfile::TempDir) -> (CleanEngine, String, String) {
    let engine = open(dir, 5).unwrap();
    sync(
        &engine,
        1,
        vec![
            item("burst", CleanCompoundKind::Burst, 0),
            item("other", CleanCompoundKind::Single, 1),
        ],
    );
    let session = engine
        .start_session(CleanQueue::Oldest, CleanMediaFilter::All, Vec::new())
        .unwrap();
    let burst = session
        .next
        .iter()
        .find(|i| i.platform_id == "burst")
        .unwrap()
        .asset_id
        .clone();
    (engine, session.session_id, burst)
}

fn open_picker(
    engine: &CleanEngine,
    session: &str,
    burst: &str,
    frames: Vec<CleanBurstFrameInput>,
) -> CleanBurstPicker {
    engine.open_burst(session.to_owned(), burst.to_owned(), frames).unwrap()
}

fn standard_frames() -> Vec<CleanBurstFrameInput> {
    vec![
        frame("burst", false, 0),
        frame("f-soft", false, 0),
        frame("f-picked", true, 0),
        frame("f-sharp", false, 4),
        frame("f-other", false, 0),
    ]
}

fn platform(picker: &CleanBurstPicker, keep: bool) -> BTreeSet<String> {
    picker
        .frames
        .iter()
        .filter(|f| f.suggest_keep == keep)
        .map(|f| f.item.platform_id.clone())
        .collect()
}

#[test]
fn the_picker_never_offers_the_representative_and_suggests_keeping_picked_and_sharpest_frames() {
    let dir = tempfile::tempdir().unwrap();
    let (engine, session, burst) = setup(&dir);
    let picker = open_picker(&engine, &session, &burst, standard_frames());
    assert_eq!(picker.representative.platform_id, "burst");
    assert!(picker.frames.iter().all(|f| f.item.platform_id != "burst"));
    let keep: BTreeSet<String> = ["f-picked", "f-sharp"].into_iter().map(String::from).collect();
    assert_eq!(platform(&picker, true), keep);
    let remove: BTreeSet<String> = ["f-soft", "f-other"].into_iter().map(String::from).collect();
    assert_eq!(platform(&picker, false), remove);
    let best = picker.best_shot.unwrap();
    assert_eq!(
        picker
            .frames
            .iter()
            .find(|f| f.item.asset_id == best)
            .unwrap()
            .item
            .platform_id,
        "f-sharp"
    );
}

#[test]
fn frame_records_stay_out_of_queues_library_counts_and_survive_a_sync_while_their_burst_does() {
    let dir = tempfile::tempdir().unwrap();
    let (engine, session, burst) = setup(&dir);
    open_picker(&engine, &session, &burst, standard_frames());
    let status = engine.library_status().unwrap();
    assert_eq!(status.available_photos, 2);
    let fresh = engine
        .start_session(CleanQueue::Newest, CleanMediaFilter::All, Vec::new())
        .unwrap();
    assert_eq!(fresh.remaining, 2);
    sync(
        &engine,
        2,
        vec![
            item("burst", CleanCompoundKind::Burst, 0),
            item("other", CleanCompoundKind::Single, 1),
        ],
    );
    let picker = engine.open_burst(session.clone(), burst.clone(), Vec::new());
    assert!(picker.is_ok());
    let reopened = open_picker(&engine, &session, &burst, standard_frames());
    assert_eq!(reopened.frames.len(), 4);
    sync(&engine, 3, vec![item("other", CleanCompoundKind::Single, 1)]);
    let gone = engine.open_burst(session, burst, standard_frames());
    assert_eq!(
        gone.err().map(|f| f.code).as_deref(),
        Some("clean.decision.item_unavailable")
    );
}

#[test]
fn accepting_puts_removed_frames_in_the_tray_and_removing_the_whole_burst_takes_them_out_with_a_notice() {
    let dir = tempfile::tempdir().unwrap();
    let (engine, session, burst) = setup(&dir);
    let picker = open_picker(&engine, &session, &burst, standard_frames());
    let remove: Vec<String> = picker
        .frames
        .iter()
        .filter(|f| !f.suggest_keep)
        .map(|f| f.item.asset_id.clone())
        .collect();
    let resolution = engine
        .resolve_burst(session.clone(), burst.clone(), remove.clone())
        .unwrap();
    assert_eq!((resolution.kept, resolution.removed), (2, 2));
    let tray: BTreeSet<String> = engine
        .tray_items(session.clone())
        .unwrap()
        .into_iter()
        .map(|i| i.asset_id)
        .collect();
    assert_eq!(tray, remove.iter().cloned().collect());
    let snapshot = engine
        .record_decision(session.clone(), burst.clone(), CleanDecision::Remove)
        .unwrap();
    assert_eq!(snapshot.tray.count, 1);
    assert_eq!(snapshot.tray.covered_frames, 2);
    let refused = engine.open_burst(session.clone(), burst.clone(), standard_frames());
    assert_eq!(
        refused.err().map(|f| f.code).as_deref(),
        Some("clean.burst.decided_remove")
    );
    let batch = engine.prepare_batch(session.clone(), None, None).unwrap();
    assert_eq!(batch.platform_ids, vec!["burst".to_owned()]);
    engine.settle_batch(batch.batch_id, batch.platform_ids, false).unwrap();
    let after = engine.resume_session(session, CleanAlbumUpdate::Unchanged).unwrap();
    assert_eq!(after.tray.count + after.tray.covered_frames, 0);
}

#[test]
fn undoing_a_burst_choice_reverses_every_frame_decision_together() {
    let dir = tempfile::tempdir().unwrap();
    let (engine, session, burst) = setup(&dir);
    let picker = open_picker(&engine, &session, &burst, standard_frames());
    let all: Vec<String> = picker.frames.iter().map(|f| f.item.asset_id.clone()).collect();
    engine.resolve_burst(session.clone(), burst.clone(), all).unwrap();
    assert_eq!(engine.tray_items(session.clone()).unwrap().len(), 4);
    engine.undo_decision(session.clone()).unwrap();
    assert_eq!(engine.tray_items(session).unwrap().len(), 0);
}

#[test]
fn frames_the_library_no_longer_holds_are_left_out_of_the_next_batch() {
    let dir = tempfile::tempdir().unwrap();
    let (engine, session, burst) = setup(&dir);
    let picker = open_picker(&engine, &session, &burst, standard_frames());
    let all: Vec<String> = picker.frames.iter().map(|f| f.item.asset_id.clone()).collect();
    engine.resolve_burst(session.clone(), burst, all).unwrap();
    let listed: BTreeSet<String> = engine.tray_frames(session.clone()).unwrap().into_iter().collect();
    let expected: BTreeSet<String> = ["f-soft", "f-picked", "f-sharp", "f-other"]
        .into_iter()
        .map(String::from)
        .collect();
    assert_eq!(listed, expected);
    let marked = engine
        .mark_frames_gone(vec!["f-soft".into(), "f-other".into(), "other".into(), "burst".into()])
        .unwrap();
    assert_eq!(marked, 2);
    let batch = engine.prepare_batch(session.clone(), None, None).unwrap();
    let ids: BTreeSet<String> = batch.platform_ids.into_iter().collect();
    let kept: BTreeSet<String> = ["f-picked", "f-sharp"].into_iter().map(String::from).collect();
    assert_eq!(ids, kept);
    assert_eq!(engine.library_status().unwrap().available_photos, 2);
}
