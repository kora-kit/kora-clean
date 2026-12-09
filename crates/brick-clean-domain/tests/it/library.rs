use brick_clean_domain::MAX_PAGE_ITEMS;
use brick_clean_domain::api::engine::CleanEngine;
use brick_clean_domain::api::library::{
    CleanAccessLevel, CleanAssetMetadata, CleanCompoundKind, CleanLibraryStatus, CleanMediaKind, CleanSyncCounts,
    CleanSyncPage,
};

use crate::open;

fn photo(id: &str) -> CleanAssetMetadata {
    CleanAssetMetadata {
        platform_id: id.to_owned(),
        media_kind: CleanMediaKind::Photo,
        compound_kind: CleanCompoundKind::Single,
        part_count: 1,
        captured_at_ms: 1_700_000_000_000,
        pixel_width: 4000,
        pixel_height: 3000,
        duration_seconds: None,
        byte_size: Some(2_000_000),
        on_device: true,
        screen_capture: false,
        burst_key: None,
        favourite: false,
    }
}

fn video(id: &str) -> CleanAssetMetadata {
    CleanAssetMetadata {
        media_kind: CleanMediaKind::Video,
        duration_seconds: Some(12.5),
        ..photo(id)
    }
}

fn page(generation: i64, items: Vec<CleanAssetMetadata>, last: bool) -> CleanSyncPage {
    CleanSyncPage {
        generation,
        access: CleanAccessLevel::Full,
        items,
        last,
    }
}

fn sync(engine: &CleanEngine, page: CleanSyncPage) -> Result<(u32, u32, u32), String> {
    engine
        .sync_library_page(page)
        .map(
            |CleanSyncCounts {
                 added,
                 changed,
                 unavailable,
             }| (added, changed, unavailable),
        )
        .map_err(|failure| failure.code)
}

fn available(engine: &CleanEngine) -> (u32, u32) {
    let CleanLibraryStatus {
        available_photos,
        available_videos,
        ..
    } = engine.library_status().unwrap();
    (available_photos, available_videos)
}

fn library(n: usize) -> Vec<CleanAssetMetadata> {
    (0..n).map(|i| photo(&format!("p{i}"))).collect()
}

#[test]
fn syncing_the_same_library_twice_reports_nothing_new_the_second_time() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 1).unwrap();
    assert_eq!(sync(&engine, page(1, library(5), true)), Ok((5, 0, 0)));
    assert_eq!(sync(&engine, page(2, library(5), true)), Ok((0, 0, 0)));
    assert_eq!(available(&engine), (5, 0));
}

#[test]
fn items_seen_on_any_page_of_a_sync_stay_available() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 1).unwrap();
    let items = library(6);
    sync(&engine, page(1, items[..3].to_vec(), false)).unwrap();
    sync(&engine, page(1, items[3..].to_vec(), true)).unwrap();
    sync(&engine, page(2, items[..3].to_vec(), false)).unwrap();
    assert_eq!(sync(&engine, page(2, items[3..].to_vec(), true)), Ok((0, 0, 0)));
    assert_eq!(available(&engine), (6, 0));
}

#[test]
fn an_item_missing_from_a_completed_sync_becomes_unavailable_and_returns_when_seen_again() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 1).unwrap();
    sync(&engine, page(1, vec![photo("a"), photo("b"), video("c")], true)).unwrap();
    assert_eq!(
        sync(&engine, page(2, vec![photo("a"), video("c")], true)),
        Ok((0, 0, 1))
    );
    assert_eq!(available(&engine), (1, 1));
    assert_eq!(
        sync(&engine, page(3, vec![photo("a"), photo("b"), video("c")], true)),
        Ok((1, 0, 0))
    );
    assert_eq!(available(&engine), (2, 1));
}

#[test]
fn a_page_that_is_not_the_last_makes_nothing_unavailable() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 1).unwrap();
    sync(&engine, page(1, library(4), true)).unwrap();
    assert_eq!(sync(&engine, page(2, library(1), false)), Ok((0, 0, 0)));
    assert_eq!(available(&engine), (4, 0));
}

#[test]
fn a_changed_field_is_reported_as_changed() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 1).unwrap();
    sync(&engine, page(1, vec![photo("a"), photo("b")], true)).unwrap();
    let resized = CleanAssetMetadata {
        byte_size: Some(1),
        ..photo("a")
    };
    let moved_off_device = CleanAssetMetadata {
        on_device: false,
        ..photo("b")
    };
    assert_eq!(
        sync(&engine, page(2, vec![resized, moved_off_device], true)),
        Ok((0, 2, 0))
    );
}

#[test]
fn malformed_pages_are_refused_whole_and_change_nothing() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 1).unwrap();
    sync(&engine, page(1, library(3), true)).unwrap();
    let negative = CleanAssetMetadata {
        byte_size: Some(-1),
        ..photo("new")
    };
    let endless = CleanAssetMetadata {
        duration_seconds: Some(f64::INFINITY),
        ..video("new")
    };
    let no_parts = CleanAssetMetadata {
        part_count: 0,
        ..photo("new")
    };
    let bad_pages = [
        vec![photo("new"), photo("x"), photo("x")],
        vec![photo("new"), negative],
        vec![photo("new"), endless],
        vec![photo("new"), no_parts],
        vec![photo("")],
        library(MAX_PAGE_ITEMS + 1),
    ];
    for items in bad_pages {
        assert_eq!(
            sync(&engine, page(2, items, true)).err().as_deref(),
            Some("clean.library.invalid_page")
        );
        assert_eq!(available(&engine), (3, 0));
    }
    assert_eq!(sync(&engine, page(2, library(3), true)), Ok((0, 0, 0)));
}

#[test]
fn a_full_page_of_the_maximum_size_is_accepted() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 1).unwrap();
    assert_eq!(
        sync(&engine, page(1, library(MAX_PAGE_ITEMS), true)),
        Ok((u32::try_from(MAX_PAGE_ITEMS).unwrap(), 0, 0))
    );
}

#[test]
fn pages_from_an_older_or_finished_sync_are_refused_as_stale() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 1).unwrap();
    sync(&engine, page(1, library(2), false)).unwrap();
    sync(&engine, page(2, library(2), false)).unwrap();
    assert_eq!(
        sync(&engine, page(1, library(1), true)).err().as_deref(),
        Some("clean.library.stale_generation")
    );
    sync(&engine, page(2, vec![], true)).unwrap();
    assert_eq!(
        sync(&engine, page(2, library(1), true)).err().as_deref(),
        Some("clean.library.stale_generation")
    );
    assert_eq!(available(&engine), (2, 0));
}

#[test]
fn a_skipped_generation_is_refused() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 1).unwrap();
    assert_eq!(
        sync(&engine, page(3, library(1), true)).err().as_deref(),
        Some("clean.library.invalid_page")
    );
    assert_eq!(engine.library_status().unwrap().generation, 0);
}

#[test]
fn losing_access_makes_every_item_unavailable_and_a_page_without_access_holds_no_items() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 1).unwrap();
    sync(&engine, page(1, vec![photo("a"), video("b")], true)).unwrap();
    let denied_with_items = CleanSyncPage {
        access: CleanAccessLevel::Denied,
        ..page(2, vec![photo("a")], true)
    };
    assert_eq!(
        sync(&engine, denied_with_items).err().as_deref(),
        Some("clean.library.invalid_page")
    );
    for (generation, access) in [(2, CleanAccessLevel::Denied), (3, CleanAccessLevel::Restricted)] {
        let lost = CleanSyncPage {
            access,
            ..page(generation, vec![], true)
        };
        sync(&engine, lost).unwrap();
        assert_eq!(available(&engine), (0, 0));
    }
}

#[test]
fn library_state_survives_reopening_the_engine() {
    let dir = tempfile::tempdir().unwrap();
    sync(&open(&dir, 1).unwrap(), page(1, vec![photo("a"), video("b")], false)).unwrap();
    let engine = open(&dir, 1).unwrap();
    let status = engine.library_status().unwrap();
    assert_eq!((status.generation, status.sync_complete), (1, false));
    assert_eq!(sync(&engine, page(1, vec![photo("c")], true)), Ok((1, 0, 0)));
    assert_eq!(available(&engine), (2, 1));
}
