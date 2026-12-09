use brick_clean_domain::api::conversion::{CleanConversionKind, CleanConversionReport, CleanNewItemProtection};
use brick_clean_domain::api::engine::CleanEngine;
use brick_clean_domain::api::library::{
    CleanAccessLevel, CleanAssetMetadata, CleanCompoundKind, CleanMediaKind, CleanSyncPage,
};
use brick_clean_domain::api::review::{CleanAlbumUpdate, CleanMediaFilter, CleanQueue};

use crate::open;

const NOW_MS: i64 = 1_765_000_000_000;
const MB: i64 = 1_000_000;

fn video(id: &str, byte_size: i64, seconds: f64, short_side: i64, on_device: bool) -> CleanAssetMetadata {
    CleanAssetMetadata {
        platform_id: id.to_owned(),
        media_kind: CleanMediaKind::Video,
        compound_kind: CleanCompoundKind::Single,
        part_count: 1,
        captured_at_ms: 1_700_000_000_000,
        pixel_width: short_side * 16 / 9,
        pixel_height: short_side,
        duration_seconds: Some(seconds),
        byte_size: Some(byte_size),
        on_device,
        screen_capture: false,
        burst_key: None,
        favourite: false,
    }
}

fn library(dir: &tempfile::TempDir, items: Vec<CleanAssetMetadata>) -> (CleanEngine, String) {
    let engine = open(dir, 3).unwrap();
    engine
        .sync_library_page(CleanSyncPage {
            generation: 1,
            access: CleanAccessLevel::Full,
            items,
            last: true,
        })
        .unwrap();
    let session = engine
        .start_session(CleanQueue::Oldest, CleanMediaFilter::All, Vec::new())
        .unwrap();
    (engine, session.session_id)
}

fn asset_id(engine: &CleanEngine, session_id: &str, platform_id: &str) -> String {
    engine
        .queue_items(session_id.to_owned())
        .unwrap()
        .into_iter()
        .find(|item| item.platform_id == platform_id)
        .map(|item| item.asset_id)
        .unwrap()
}

fn tray_count(engine: &CleanEngine, session_id: &str) -> usize {
    engine.tray_items(session_id.to_owned()).unwrap().len()
}

fn plan(engine: &CleanEngine, session_id: &str, asset_id: &str) -> Result<String, String> {
    engine
        .plan_conversion(
            session_id.to_owned(),
            asset_id.to_owned(),
            CleanConversionKind::VideoCompression,
            None,
        )
        .map(|plan| plan.plan_id)
        .map_err(|failure| failure.code)
}

fn written(platform_id: &str, byte_size: i64) -> CleanConversionReport {
    CleanConversionReport::Written {
        platform_id: platform_id.to_owned(),
        byte_size,
    }
}

#[test]
fn an_unconfirmed_conversion_leaves_the_original_undecided_and_a_confirmed_one_puts_it_in_the_tray() {
    let reports = [
        (
            CleanConversionReport::Failed {
                code: "cancelled".into(),
            },
            false,
        ),
        (written("new-1", 400 * MB), false),
        (written("new-2", 401 * MB), false),
        (written("v", 10 * MB), false),
        (written("new-3", 120 * MB), true),
    ];
    for (report, confirmed) in reports {
        let dir = tempfile::tempdir().unwrap();
        let (engine, session) = library(&dir, vec![video("v", 400 * MB, 60.0, 1080, true)]);
        let original = asset_id(&engine, &session, "v");
        let plan_id = plan(&engine, &session, &original).unwrap();
        let _ = engine.record_conversion(plan_id.clone(), report);
        assert_eq!(tray_count(&engine, &session), usize::from(confirmed));
        let again = engine.record_conversion(plan_id, written("new-4", MB));
        assert_eq!(
            again.err().map(|f| f.code).as_deref(),
            Some("clean.conversion.already_recorded")
        );
    }
}

#[test]
fn conversion_space_is_the_original_size_minus_the_new_size_and_nothing_when_the_confirmation_is_cancelled() {
    for (gone, original_size, new_size) in [
        (true, 400 * MB, 120 * MB),
        (false, 400 * MB, 120 * MB),
        (true, 900 * MB, 1),
    ] {
        let dir = tempfile::tempdir().unwrap();
        let (engine, session) = library(
            &dir,
            vec![
                video("v", original_size, 60.0, 1080, true),
                video("w", 50 * MB, 10.0, 1080, true),
            ],
        );
        let original = asset_id(&engine, &session, "v");
        let plan_id = plan(&engine, &session, &original).unwrap();
        engine.record_conversion(plan_id, written("new", new_size)).unwrap();
        let batch = engine.prepare_batch(session.clone(), None, None).unwrap();
        let removed = if gone { batch.platform_ids.clone() } else { Vec::new() };
        engine.settle_batch(batch.batch_id, removed, false).unwrap();
        let stats = engine.read_stats(NOW_MS, 0).unwrap();
        assert_eq!(stats.converted_bytes, if gone { original_size - new_size } else { 0 });
        assert_eq!(stats.freed_bytes, 0);
        assert_eq!(stats.removed, u32::from(gone));
    }
}

#[test]
fn a_video_is_convertible_only_when_the_estimate_is_at_least_a_fifth_smaller() {
    let dir = tempfile::tempdir().unwrap();
    let sizes = [MB, 20 * MB, 40 * MB, 47 * MB, 48 * MB, 60 * MB, 400 * MB];
    let items = sizes
        .iter()
        .enumerate()
        .map(|(i, size)| video(&format!("v{i}"), *size, 60.0, 1080, true))
        .collect();
    let (engine, session) = library(&dir, items);
    for (i, size) in sizes.iter().enumerate() {
        let original = asset_id(&engine, &session, &format!("v{i}"));
        match engine.plan_conversion(session.clone(), original, CleanConversionKind::VideoCompression, None) {
            Ok(plan) => {
                let estimate = plan.estimated_size.unwrap();
                assert!(estimate * 100 <= size * 80, "size {size} estimate {estimate}");
            }
            Err(failure) => assert_eq!(failure.code, "clean.conversion.little_to_gain"),
        }
    }
    let accepted = sizes
        .iter()
        .enumerate()
        .filter(|(i, _)| {
            let original = asset_id(&engine, &session, &format!("v{i}"));
            plan(&engine, &session, &original).is_ok()
        })
        .count();
    assert!(accepted > 0 && accepted < sizes.len());
}

#[test]
fn items_not_on_the_device_or_without_room_for_the_new_item_are_refused() {
    let dir = tempfile::tempdir().unwrap();
    let (engine, session) = library(
        &dir,
        vec![
            video("cloud", 400 * MB, 60.0, 1080, false),
            video("here", 400 * MB, 60.0, 1080, true),
        ],
    );
    let cloud = asset_id(&engine, &session, "cloud");
    assert_eq!(
        plan(&engine, &session, &cloud).err().as_deref(),
        Some("clean.conversion.not_on_device")
    );
    let here = asset_id(&engine, &session, "here");
    let tight = engine.plan_conversion(
        session.clone(),
        here.clone(),
        CleanConversionKind::VideoCompression,
        Some(MB),
    );
    assert_eq!(
        tight.err().map(|f| f.code).as_deref(),
        Some("clean.conversion.not_enough_space")
    );
    let roomy = engine.plan_conversion(
        session.clone(),
        here,
        CleanConversionKind::VideoCompression,
        Some(1_000 * MB),
    );
    assert!(roomy.is_ok());
    let paired = engine.plan_conversion(
        session.clone(),
        asset_id(&engine, &session, "here"),
        CleanConversionKind::PairedStill,
        None,
    );
    assert_eq!(
        paired.err().map(|f| f.code).as_deref(),
        Some("clean.conversion.wrong_kind")
    );
    let resumed = engine.resume_session(session, CleanAlbumUpdate::Unchanged).unwrap();
    assert_eq!(resumed.tray.count, 0);
}

#[test]
fn a_new_copy_the_user_asked_to_protect_is_protected_once_sync_sees_it() {
    let dir = tempfile::tempdir().unwrap();
    let original = video("v", 400 * MB, 60.0, 1080, true);
    let (engine, session) = library(&dir, vec![original.clone()]);
    let asset = asset_id(&engine, &session, "v");
    let plan_id = plan(&engine, &session, &asset).unwrap();
    let early = engine.protect_new_item(plan_id.clone());
    assert_eq!(
        early.err().map(|f| f.code).as_deref(),
        Some("clean.conversion.not_written")
    );
    engine
        .record_conversion(plan_id.clone(), written("new", 100 * MB))
        .unwrap();
    assert!(matches!(
        engine.protect_new_item(plan_id.clone()).unwrap(),
        CleanNewItemProtection::WhenSynced
    ));
    engine
        .sync_library_page(CleanSyncPage {
            generation: 2,
            access: CleanAccessLevel::Full,
            items: vec![
                original,
                video("new", 100 * MB, 60.0, 1080, true),
                video("other", 300 * MB, 60.0, 1080, true),
            ],
            last: true,
        })
        .unwrap();
    let fresh = engine
        .start_session(CleanQueue::Newest, CleanMediaFilter::All, Vec::new())
        .unwrap();
    let listed: Vec<String> = engine
        .queue_items(fresh.session_id)
        .unwrap()
        .into_iter()
        .map(|item| item.platform_id)
        .collect();
    assert!(!listed.contains(&"new".to_owned()));
    assert!(listed.contains(&"other".to_owned()));
    assert!(matches!(
        engine.protect_new_item(plan_id).unwrap(),
        CleanNewItemProtection::Protected
    ));
}
