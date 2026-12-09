use std::collections::{BTreeSet, HashMap};

use brick_clean_domain::api::easy_wins::{
    CleanGroup, CleanGroupListKind, CleanPixelLayout, CleanScanInput, CleanScanKind, CleanScanWork,
};
use brick_clean_domain::api::engine::CleanEngine;
use brick_clean_domain::api::library::{
    CleanAccessLevel, CleanAssetMetadata, CleanCompoundKind, CleanMediaKind, CleanSyncPage,
};
use brick_clean_domain::api::review::{CleanDecision, CleanMediaFilter, CleanQueue};
use image::codecs::jpeg::JpegEncoder;
use image::imageops::{self, FilterType};
use image::{Rgb, RgbImage};

use crate::open;

const BASE_MS: i64 = 1_700_000_000_000;
const SECOND: i64 = 1_000;
const HOUR: i64 = 3_600 * SECOND;

fn noise(seed: u32, x: u32, y: u32) -> u8 {
    let mut h = seed.wrapping_mul(0x9E37_79B9) ^ x.wrapping_mul(0x85EB_CA6B) ^ y.wrapping_mul(0xC2B2_AE35);
    h ^= h >> 15;
    h = h.wrapping_mul(0x2C1B_3C6D);
    h ^= h >> 12;
    (h & 0xFF) as u8
}

fn scene(seed: u32) -> RgbImage {
    let (w, h) = (200, 150);
    let mut img = RgbImage::new(w, h);
    let angle = noise(seed, 1, 1);
    for y in 0..h {
        for x in 0..w {
            let base = if angle < 128 { x * 255 / w } else { y * 255 / h };
            let base = if noise(seed, 2, 2) < 128 { base } else { 255 - base };
            let grain = u32::from(noise(seed, x / 2, y / 2));
            let v = ((base * 3 + grain) / 4) as u8;
            img.put_pixel(x, y, Rgb([v, v / 2 + 40, 255 - v]));
        }
    }
    for shape in 0..6 {
        let cx = u32::from(noise(seed, 10, shape)) * w / 256;
        let cy = u32::from(noise(seed, 11, shape)) * h / 256;
        let r = 6 + u32::from(noise(seed, 12, shape)) / 16;
        let light = noise(seed, 13, shape) > 127;
        for y in cy.saturating_sub(r)..(cy + r).min(h) {
            for x in cx.saturating_sub(r)..(cx + r).min(w) {
                let grain = noise(seed, x / 2, y / 2) / 4;
                let colour = if light {
                    [190 + grain, 190 + grain, 170 + grain]
                } else {
                    [grain, 5 + grain, 15 + grain]
                };
                img.put_pixel(x, y, Rgb(colour));
            }
        }
    }
    img
}

fn screen(seed: u32) -> RgbImage {
    let (w, h) = (120, 240);
    let mut img = RgbImage::from_pixel(w, h, Rgb([250, 250, 250]));
    for line in 0..20 {
        let y0 = 10 + line * 11;
        let len = 20 + u32::from(noise(seed, line, 3)) * 80 / 256;
        for y in y0..y0 + 5 {
            for x in 8..8 + len {
                img.put_pixel(x, y, Rgb([30, 30, 30]));
            }
        }
    }
    img
}

fn reencode(img: &RgbImage, quality: u8) -> RgbImage {
    let mut out = Vec::new();
    JpegEncoder::new_with_quality(&mut out, quality)
        .encode_image(img)
        .unwrap();
    image::load_from_memory(&out).unwrap().to_rgb8()
}

fn half(img: &RgbImage) -> RgbImage {
    imageops::resize(img, img.width() / 2, img.height() / 2, FilterType::Triangle)
}

fn blurred(img: &RgbImage, sigma: f32) -> RgbImage {
    imageops::blur(img, sigma)
}

fn flat() -> RgbImage {
    RgbImage::from_pixel(160, 120, Rgb([128, 128, 128]))
}

#[derive(Clone)]
struct Media {
    meta: CleanAssetMetadata,
    frames: Vec<RgbImage>,
}

fn photo(id: &str, at_ms: i64, img: RgbImage) -> Media {
    Media {
        meta: CleanAssetMetadata {
            platform_id: id.to_owned(),
            media_kind: CleanMediaKind::Photo,
            compound_kind: CleanCompoundKind::Single,
            part_count: 1,
            captured_at_ms: BASE_MS + at_ms,
            pixel_width: i64::from(img.width()),
            pixel_height: i64::from(img.height()),
            duration_seconds: None,
            byte_size: Some(1_000_000),
            on_device: true,
            screen_capture: false,
            burst_key: None,
            favourite: false,
        },
        frames: vec![img],
    }
}

fn screen_capture(id: &str, at_ms: i64, img: RgbImage) -> Media {
    let mut media = photo(id, at_ms, img);
    media.meta.screen_capture = true;
    media
}

fn video(id: &str, at_ms: i64, seconds: f64, frames: [RgbImage; 3]) -> Media {
    let [first, ..] = &frames;
    let mut media = photo(id, at_ms, first.clone());
    media.meta.media_kind = CleanMediaKind::Video;
    media.meta.duration_seconds = Some(seconds);
    media.frames = frames.to_vec();
    media
}

fn preview(img: &RgbImage, frame: u32) -> CleanScanInput {
    CleanScanInput::Preview {
        frame,
        width: img.width(),
        height: img.height(),
        layout: CleanPixelLayout::Rgb,
        pixels: img.as_raw().clone(),
    }
}

struct Library {
    media: HashMap<String, Media>,
    reads: Vec<String>,
}

impl Library {
    fn new(engine: &CleanEngine, media: &[Media]) -> Self {
        engine
            .sync_library_page(CleanSyncPage {
                generation: 1,
                access: CleanAccessLevel::Full,
                items: media.iter().map(|m| m.meta.clone()).collect(),
                last: true,
            })
            .unwrap();
        Self {
            media: media.iter().map(|m| (m.meta.platform_id.clone(), m.clone())).collect(),
            reads: Vec::new(),
        }
    }

    fn scan(&mut self, engine: &CleanEngine, kinds: &[CleanScanKind], stop_after: Option<usize>) {
        let scan = engine.start_scan(kinds.to_vec()).unwrap().scan_id;
        let mut done = 0;
        loop {
            let batch = engine.next_scan_work(scan.clone(), 4).unwrap();
            if batch.finished {
                return;
            }
            for work in batch.work {
                if stop_after.is_some_and(|stop| done >= stop) {
                    engine.cancel_scan(scan).unwrap();
                    return;
                }
                let CleanScanWork::Preview {
                    asset_id,
                    platform_id,
                    frames,
                } = work
                else {
                    panic!("only previews are expected");
                };
                self.reads.push(platform_id.clone());
                let media = &self.media[&platform_id];
                if frames.is_empty() {
                    engine
                        .submit_scan_input(scan.clone(), asset_id.clone(), preview(&media.frames[0], 0))
                        .unwrap();
                } else {
                    for (index, frame) in frames.iter().enumerate() {
                        engine
                            .submit_scan_input(scan.clone(), asset_id.clone(), preview(&media.frames[index], *frame))
                            .unwrap();
                    }
                }
                done += 1;
            }
        }
    }
}

fn scanned(media: &[Media], kinds: &[CleanScanKind]) -> (tempfile::TempDir, CleanEngine, Library) {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 3).unwrap();
    let mut library = Library::new(&engine, media);
    library.scan(&engine, kinds, None);
    (dir, engine, library)
}

fn groups(engine: &CleanEngine, kind: CleanGroupListKind) -> Vec<CleanGroup> {
    engine.list_groups(kind).unwrap().groups
}

fn platform_sets(groups: &[CleanGroup]) -> BTreeSet<BTreeSet<String>> {
    groups
        .iter()
        .map(|g| g.members.iter().map(|m| m.item.platform_id.clone()).collect())
        .collect()
}

fn set(ids: &[&str]) -> BTreeSet<String> {
    ids.iter().map(|id| (*id).to_owned()).collect()
}

fn kept(group: &CleanGroup) -> Vec<String> {
    group
        .members
        .iter()
        .filter(|m| m.suggested == CleanDecision::Keep)
        .map(|m| m.item.platform_id.clone())
        .collect()
}

fn best_shot(group: &CleanGroup) -> Option<String> {
    let id = group.best_shot.as_ref()?;
    group
        .members
        .iter()
        .find(|m| &m.item.asset_id == id)
        .map(|m| m.item.platform_id.clone())
}

#[test]
fn a_photo_its_lower_quality_copy_and_its_half_size_copy_form_one_series() {
    let original = scene(1);
    let media = [
        photo("original", 0, original.clone()),
        photo("low_quality", 20 * SECOND, reencode(&original, 35)),
        photo("half", 50 * SECOND, half(&original)),
        photo("other", 30 * SECOND, scene(2)),
    ];
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::LookAlike]);
    let series = groups(&engine, CleanGroupListKind::LookAlike);
    assert_eq!(
        platform_sets(&series),
        [set(&["original", "low_quality", "half"])].into()
    );
}

#[test]
fn unrelated_generated_photos_taken_together_form_no_series() {
    let media: Vec<Media> = (10..30)
        .map(|seed| photo(&format!("p{seed}"), i64::from(seed) * SECOND, scene(seed)))
        .collect();
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::LookAlike]);
    assert!(groups(&engine, CleanGroupListKind::LookAlike).is_empty());
}

#[test]
fn the_same_photo_taken_further_apart_than_the_window_forms_no_series() {
    let original = scene(3);
    let media = [
        photo("first", 0, original.clone()),
        photo("later", 121 * SECOND, reencode(&original, 60)),
    ];
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::LookAlike]);
    assert!(groups(&engine, CleanGroupListKind::LookAlike).is_empty());
}

#[test]
fn the_best_shot_is_the_sharpest_and_the_next_sharpest_takes_over_when_it_is_removed() {
    let original = scene(4);
    let media = [
        photo("blur3", 0, blurred(&original, 3.0)),
        photo("sharp", 10 * SECOND, original.clone()),
        photo("blur1", 20 * SECOND, blurred(&original, 1.0)),
        photo("blur2", 30 * SECOND, blurred(&original, 2.0)),
    ];
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::LookAlike]);
    assert_eq!(groups(&engine, CleanGroupListKind::LookAlike).len(), 1);
    let session = engine
        .start_session(CleanQueue::LookAlike, CleanMediaFilter::All, Vec::new())
        .unwrap()
        .session_id;
    let mut order = Vec::new();
    for _ in 0..3 {
        let series = groups(&engine, CleanGroupListKind::LookAlike);
        assert_eq!(series.len(), 1);
        let best = best_shot(&series[0]).unwrap();
        assert_eq!(kept(&series[0]), vec![best.clone()]);
        let member = series[0].members.iter().find(|m| m.item.platform_id == best).unwrap();
        engine
            .record_decision(session.clone(), member.item.asset_id.clone(), CleanDecision::Remove)
            .unwrap();
        order.push(best);
    }
    assert_eq!(order, ["sharp", "blur1", "blur2"]);
}

#[test]
fn every_series_labels_as_best_shot_the_member_it_suggests_keeping() {
    let mut media = Vec::new();
    for seed in 0..6_u32 {
        let base = scene(40 + seed);
        let at = i64::from(seed) * HOUR;
        media.push(photo(&format!("s{seed}a"), at, base.clone()));
        media.push(photo(&format!("s{seed}b"), at + 5 * SECOND, reencode(&base, 30)));
        media.push(photo(&format!("s{seed}c"), at + 9 * SECOND, blurred(&base, 1.5)));
    }
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::LookAlike]);
    let series = groups(&engine, CleanGroupListKind::LookAlike);
    assert_eq!(series.len(), 6);
    for group in &series {
        let best = best_shot(group).unwrap();
        assert!(kept(group).contains(&best));
        assert!(group.members.iter().any(|m| m.suggested == CleanDecision::Remove));
    }
}

#[test]
fn a_series_never_suggests_removing_every_member_and_keeps_favourites() {
    let base = scene(5);
    let mut favourite = photo("favourite", 0, blurred(&base, 3.0));
    favourite.meta.favourite = true;
    let media = [
        favourite,
        photo("sharp", 10 * SECOND, base.clone()),
        photo("copy", 20 * SECOND, reencode(&base, 40)),
    ];
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::LookAlike]);
    let series = groups(&engine, CleanGroupListKind::LookAlike);
    assert_eq!(series.len(), 1);
    let keep = kept(&series[0]);
    assert!(keep.contains(&"favourite".to_owned()));
    assert!(keep.contains(&"sharp".to_owned()));
}

#[test]
fn a_protected_photo_joins_no_series() {
    let base = scene(6);
    let media = [
        photo("a", 0, base.clone()),
        photo("b", 10 * SECOND, reencode(&base, 40)),
        photo("c", 20 * SECOND, half(&base)),
    ];
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::LookAlike]);
    let series = groups(&engine, CleanGroupListKind::LookAlike);
    let c = series[0].members.iter().find(|m| m.item.platform_id == "c").unwrap();
    engine.set_protected(vec![c.item.asset_id.clone()], true).unwrap();
    let series = groups(&engine, CleanGroupListKind::LookAlike);
    assert_eq!(platform_sets(&series), [set(&["a", "b"])].into());
}

#[test]
fn the_same_screen_captured_within_a_day_groups_and_keeps_the_latest() {
    let page = screen(7);
    let media = [
        screen_capture("morning", 0, page.clone()),
        screen_capture("evening", 10 * HOUR, reencode(&page, 50)),
        screen_capture("noon", 4 * HOUR, page.clone()),
        screen_capture("next_week", 7 * 24 * HOUR, page.clone()),
        photo("photo", 60 * SECOND, page.clone()),
    ];
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::ScreenLookAlike, CleanScanKind::LookAlike]);
    let screens = groups(&engine, CleanGroupListKind::ScreenLookAlike);
    assert_eq!(platform_sets(&screens), [set(&["morning", "noon", "evening"])].into());
    assert_eq!(kept(&screens[0]), ["evening"]);
    assert!(screens[0].best_shot.is_none());
    assert!(groups(&engine, CleanGroupListKind::LookAlike).is_empty());
}

#[test]
fn a_video_and_its_re_encoding_form_a_series_and_different_content_or_length_does_not() {
    let frames = |seed: u32| [scene(seed), scene(seed + 1), scene(seed + 2)];
    let encoded = |seed: u32| {
        let [a, b, c] = frames(seed);
        [reencode(&a, 35), reencode(&b, 35), reencode(&c, 35)]
    };
    let mut big = video("big", 0, 30.0, frames(60));
    big.meta.pixel_width = 3840;
    big.meta.pixel_height = 2160;
    let media = [
        big,
        video("small", HOUR, 31.0, encoded(60)),
        video("longer", 2 * HOUR, 40.0, encoded(60)),
        video("unrelated", 3 * HOUR, 30.0, frames(70)),
    ];
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::VideoLookAlike]);
    let series = groups(&engine, CleanGroupListKind::VideoLookAlike);
    assert_eq!(platform_sets(&series), [set(&["big", "small"])].into());
    assert_eq!(kept(&series[0]), ["big"]);
}

#[test]
fn soft_shots_list_only_the_clearly_blurred_photos_softest_first() {
    let mut media: Vec<Media> = (0..40)
        .map(|seed| photo(&format!("sharp{seed}"), i64::from(seed) * HOUR, scene(100 + seed)))
        .collect();
    media.push(photo("soft", 50 * HOUR, blurred(&scene(200), 4.0)));
    media.push(photo("softer", 51 * HOUR, blurred(&scene(201), 8.0)));
    media.push(photo("flat", 52 * HOUR, flat()));
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::SoftShots]);
    let session = engine
        .start_session(CleanQueue::SoftShots, CleanMediaFilter::All, Vec::new())
        .unwrap()
        .session_id;
    let listed: Vec<String> = engine
        .queue_items(session)
        .unwrap()
        .into_iter()
        .map(|item| item.platform_id)
        .collect();
    assert_eq!(listed, ["softer", "soft"]);
}

#[test]
fn a_uniformly_sharp_library_has_no_soft_shots() {
    let media: Vec<Media> = (0..30)
        .map(|seed| photo(&format!("p{seed}"), i64::from(seed) * HOUR, scene(300 + seed)))
        .collect();
    let (_dir, engine, _) = scanned(&media, &[CleanScanKind::SoftShots]);
    let started = engine
        .start_session(CleanQueue::SoftShots, CleanMediaFilter::All, Vec::new())
        .map_err(|failure| failure.code);
    assert_eq!(started.err().as_deref(), Some("clean.session.empty_queue"));
}

#[test]
fn a_cancelled_preview_scan_resumes_with_only_the_unfinished_items() {
    let media: Vec<Media> = (0..10)
        .map(|seed| photo(&format!("p{seed}"), i64::from(seed) * SECOND, scene(400 + seed / 2)))
        .collect();
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 3).unwrap();
    let mut library = Library::new(&engine, &media);
    library.scan(&engine, &[CleanScanKind::LookAlike], Some(4));
    let first: BTreeSet<String> = library.reads.drain(..).collect();
    drop(engine);
    let engine = open(&dir, 3).unwrap();
    library.scan(&engine, &[CleanScanKind::LookAlike], None);
    let second: BTreeSet<String> = library.reads.iter().cloned().collect();
    assert_eq!(first.len(), 4);
    assert_eq!(second.len(), 6);
    assert!(first.is_disjoint(&second));
    let (_dir, fresh, _) = scanned(&media, &[CleanScanKind::LookAlike]);
    assert_eq!(
        platform_sets(&groups(&engine, CleanGroupListKind::LookAlike)),
        platform_sets(&groups(&fresh, CleanGroupListKind::LookAlike))
    );
}

#[test]
fn a_preview_over_the_size_limit_is_refused_and_recorded_against_the_item() {
    let base = scene(8);
    let media = [photo("a", 0, base.clone()), photo("b", 10 * SECOND, base)];
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 3).unwrap();
    Library::new(&engine, &media);
    let scan = engine.start_scan(vec![CleanScanKind::LookAlike]).unwrap().scan_id;
    let batch = engine.next_scan_work(scan.clone(), 4).unwrap();
    let CleanScanWork::Preview { asset_id, .. } = &batch.work[0] else {
        panic!("a preview is expected");
    };
    let huge = RgbImage::new(300, 20);
    let refused = engine
        .submit_scan_input(scan.clone(), asset_id.clone(), preview(&huge, 0))
        .map_err(|failure| failure.code);
    assert_eq!(refused.err().as_deref(), Some("clean.scan.too_large"));
    assert_eq!(
        engine.list_groups(CleanGroupListKind::LookAlike).unwrap().not_scanned,
        1
    );
}

#[test]
fn every_list_kind_answers_without_any_purchase() {
    let (_dir, engine, _) = scanned(
        &[photo("a", 0, scene(9))],
        &[
            CleanScanKind::LookAlike,
            CleanScanKind::ScreenLookAlike,
            CleanScanKind::VideoLookAlike,
            CleanScanKind::SoftShots,
        ],
    );
    for kind in [
        CleanGroupListKind::LookAlike,
        CleanGroupListKind::ScreenLookAlike,
        CleanGroupListKind::VideoLookAlike,
        CleanGroupListKind::SoftShots,
    ] {
        assert!(engine.list_groups(kind).is_ok());
    }
}
