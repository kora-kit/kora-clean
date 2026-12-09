use std::collections::{BTreeMap, BTreeSet, HashMap};

use brick_clean_domain::api::easy_wins::{
    CleanGroupList, CleanGroupListKind, CleanPartChunk, CleanScanInput, CleanScanKind, CleanScanWork,
};
use brick_clean_domain::api::engine::CleanEngine;
use brick_clean_domain::api::library::{
    CleanAccessLevel, CleanAssetMetadata, CleanCompoundKind, CleanMediaKind, CleanSyncPage,
};
use brick_clean_domain::api::review::{CleanDecision, CleanMediaFilter, CleanQueue};

use crate::open;

const MINUTE_MS: i64 = 60_000;

#[derive(Clone)]
struct File {
    meta: CleanAssetMetadata,
    parts: Vec<Vec<u8>>,
}

fn file(id: &str, minute: i64, parts: Vec<Vec<u8>>) -> File {
    let size = parts.iter().map(Vec::len).sum::<usize>();
    File {
        meta: CleanAssetMetadata {
            platform_id: id.to_owned(),
            media_kind: CleanMediaKind::Photo,
            compound_kind: if parts.len() > 1 {
                CleanCompoundKind::LivePair
            } else {
                CleanCompoundKind::Single
            },
            part_count: i64::try_from(parts.len()).unwrap(),
            captured_at_ms: 1_700_000_000_000 + minute * MINUTE_MS,
            pixel_width: 10,
            pixel_height: 10,
            duration_seconds: None,
            byte_size: Some(i64::try_from(size).unwrap()),
            on_device: true,
            screen_capture: false,
            burst_key: None,
            favourite: false,
        },
        parts,
    }
}

fn bytes(seed: u8, len: usize) -> Vec<u8> {
    (0..len)
        .map(|i| seed.wrapping_mul(31).wrapping_add((i % 251) as u8))
        .collect()
}

fn sync(engine: &CleanEngine, generation: i64, files: &[File]) {
    let chunks: Vec<&[File]> = files.chunks(1_000).collect();
    let last = chunks.len().saturating_sub(1);
    for (index, chunk) in chunks.iter().enumerate() {
        engine
            .sync_library_page(CleanSyncPage {
                generation,
                access: CleanAccessLevel::Full,
                items: chunk.iter().map(|f| f.meta.clone()).collect(),
                last: index == last,
            })
            .unwrap();
    }
}

struct Library {
    files: HashMap<String, File>,
    chunk: usize,
    reads: Vec<String>,
    max_in_flight: usize,
}

impl Library {
    fn new(files: &[File]) -> Self {
        Self {
            files: files.iter().map(|f| (f.meta.platform_id.clone(), f.clone())).collect(),
            chunk: 7,
            reads: Vec::new(),
            max_in_flight: 0,
        }
    }

    fn inputs(&self, platform_id: &str, reference: Option<&str>) -> Vec<CleanScanInput> {
        let parts = &self.files[platform_id].parts;
        let reference = reference.map(|r| &self.files[r].parts);
        let mut inputs = Vec::new();
        for (part, data) in parts.iter().enumerate() {
            let mut offset = 0;
            loop {
                let end = (offset + self.chunk).min(data.len());
                let at = CleanPartChunk {
                    part: u32::try_from(part).unwrap(),
                    offset: offset as u64,
                    part_size: data.len() as u64,
                    last: part + 1 == parts.len() && end == data.len(),
                };
                let slice = data[offset..end].to_vec();
                inputs.push(match reference {
                    None => CleanScanInput::Chunk { at, bytes: slice },
                    Some(reference) => CleanScanInput::CompareChunk {
                        at,
                        bytes: slice,
                        reference_bytes: reference[part][offset..end].to_vec(),
                    },
                });
                offset = end;
                if offset >= data.len() {
                    break;
                }
            }
        }
        inputs
    }

    fn run(&mut self, engine: &CleanEngine, stop_after: Option<usize>) -> String {
        let started = engine.start_scan(vec![CleanScanKind::Identical]).unwrap();
        let scan = started.scan_id;
        let mut done = 0;
        loop {
            let batch = engine.next_scan_work(scan.clone(), 1_000).unwrap();
            if batch.finished {
                return scan;
            }
            self.max_in_flight = self.max_in_flight.max(batch.work.len());
            for work in batch.work {
                if stop_after.is_some_and(|stop| done >= stop) {
                    return scan;
                }
                let (asset, inputs) = match work {
                    CleanScanWork::Hash {
                        asset_id, platform_id, ..
                    } => {
                        self.reads.push(platform_id.clone());
                        (asset_id, self.inputs(&platform_id, None))
                    }
                    CleanScanWork::Compare {
                        asset_id,
                        platform_id,
                        reference_platform_id,
                        ..
                    } => (asset_id, self.inputs(&platform_id, Some(&reference_platform_id))),
                    CleanScanWork::Preview { .. } => panic!("an identical scan hands out no previews"),
                };
                for input in inputs {
                    engine.submit_scan_input(scan.clone(), asset.clone(), input).unwrap();
                }
                done += 1;
            }
        }
    }
}

fn groups(engine: &CleanEngine) -> Result<CleanGroupList, String> {
    engine
        .list_groups(CleanGroupListKind::Identical)
        .map_err(|failure| failure.code)
}

fn platform_sets(engine: &CleanEngine) -> BTreeSet<BTreeSet<String>> {
    groups(engine)
        .unwrap()
        .groups
        .iter()
        .map(|g| g.members.iter().map(|m| m.item.platform_id.clone()).collect())
        .collect()
}

fn set(ids: &[&str]) -> BTreeSet<String> {
    ids.iter().map(|id| (*id).to_owned()).collect()
}

fn scanned(files: &[File]) -> (tempfile::TempDir, CleanEngine, Library) {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 1, files);
    let mut library = Library::new(files);
    library.run(&engine, None);
    (dir, engine, library)
}

fn mixed_library() -> Vec<File> {
    let mut one_byte_off = bytes(1, 40);
    one_byte_off[17] ^= 1;
    vec![
        file("a1", 0, vec![bytes(1, 40)]),
        file("a2", 5, vec![bytes(1, 40)]),
        file("a3", 1, vec![bytes(1, 40)]),
        file("near", 2, vec![one_byte_off]),
        file("b1", 3, vec![bytes(2, 64)]),
        file("b2", 4, vec![bytes(2, 64)]),
        file("lone", 6, vec![bytes(3, 40)]),
    ]
}

#[test]
fn equal_files_form_one_group_and_a_file_one_byte_different_never_joins_it() {
    let (_dir, engine, _) = scanned(&mixed_library());
    assert_eq!(
        platform_sets(&engine),
        BTreeSet::from([set(&["a1", "a2", "a3"]), set(&["b1", "b2"])])
    );
}

#[test]
fn the_earliest_copy_is_suggested_keep_and_every_other_copy_remove() {
    let (_dir, engine, _) = scanned(&mixed_library());
    let list = groups(&engine).unwrap();
    for group in &list.groups {
        let earliest = group.members.iter().min_by_key(|m| m.item.captured_at_ms).unwrap();
        for member in &group.members {
            let expected = if member.item.asset_id == earliest.item.asset_id {
                CleanDecision::Keep
            } else {
                CleanDecision::Remove
            };
            assert_eq!(member.suggested, expected);
        }
    }
}

#[test]
fn a_group_keeps_one_member_even_when_every_member_was_already_marked_remove() {
    let (_dir, engine, _) = scanned(&mixed_library());
    let session = engine
        .start_session(CleanQueue::Oldest, CleanMediaFilter::All, Vec::new())
        .unwrap();
    for item in groups(&engine).unwrap().groups.iter().flat_map(|g| g.members.clone()) {
        engine
            .record_decision(session.session_id.clone(), item.item.asset_id, CleanDecision::Remove)
            .unwrap();
    }
    for group in groups(&engine).unwrap().groups {
        let keepers = group
            .members
            .iter()
            .filter(|m| m.suggested == CleanDecision::Keep)
            .count();
        assert_eq!(keepers, 1);
    }
}

#[test]
fn a_member_already_kept_stays_the_keeper_of_its_group() {
    let (_dir, engine, _) = scanned(&mixed_library());
    let later = groups(&engine)
        .unwrap()
        .groups
        .into_iter()
        .flat_map(|g| g.members)
        .find(|m| m.item.platform_id == "a2")
        .unwrap();
    let session = engine
        .start_session(CleanQueue::Newest, CleanMediaFilter::All, Vec::new())
        .unwrap();
    engine
        .record_decision(session.session_id, later.item.asset_id, CleanDecision::Keep)
        .unwrap();
    let group = groups(&engine)
        .unwrap()
        .groups
        .into_iter()
        .find(|g| g.members.len() == 3)
        .unwrap();
    let keepers: BTreeSet<String> = group
        .members
        .iter()
        .filter(|m| m.suggested == CleanDecision::Keep)
        .map(|m| m.item.platform_id.clone())
        .collect();
    assert_eq!(keepers, set(&["a2"]));
}

#[test]
fn resolving_a_group_records_its_choice_and_puts_the_removals_in_a_tray() {
    let (_dir, engine, _) = scanned(&mixed_library());
    let group = groups(&engine)
        .unwrap()
        .groups
        .into_iter()
        .find(|g| g.members.len() == 3)
        .unwrap();
    let keep = vec![group.members[1].item.asset_id.clone()];
    assert_eq!(
        engine
            .resolve_group(group.group_id.clone(), vec![])
            .map_err(|f| f.code)
            .unwrap_err(),
        "clean.group.no_keeper"
    );
    let resolution = engine.resolve_group(group.group_id.clone(), keep.clone()).unwrap();
    assert_eq!((resolution.kept, resolution.removed), (1, 2));
    let tray: BTreeSet<String> = engine
        .tray_items(resolution.session_id)
        .unwrap()
        .into_iter()
        .map(|i| i.asset_id)
        .collect();
    let expected: BTreeSet<String> = group
        .members
        .iter()
        .map(|m| m.item.asset_id.clone())
        .filter(|id| !keep.contains(id))
        .collect();
    assert_eq!(tray, expected);
    assert!(
        groups(&engine)
            .unwrap()
            .groups
            .iter()
            .all(|g| g.group_id != group.group_id)
    );
}

#[test]
fn a_dismissed_group_stays_hidden_until_its_members_change() {
    let mut files = mixed_library();
    let (dir, engine, _) = scanned(&files);
    let group = groups(&engine)
        .unwrap()
        .groups
        .into_iter()
        .find(|g| g.members.len() == 2)
        .unwrap();
    engine.dismiss_group(group.group_id).unwrap();
    assert_eq!(platform_sets(&engine), BTreeSet::from([set(&["a1", "a2", "a3"])]));
    files.push(file("b3", 9, vec![bytes(2, 64)]));
    drop(engine);
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 2, &files);
    Library::new(&files).run(&engine, None);
    assert!(platform_sets(&engine).contains(&set(&["b1", "b2", "b3"])));
}

#[test]
fn items_not_on_the_device_are_never_read_and_never_grouped() {
    let mut files = mixed_library();
    files[1].meta.on_device = false;
    files[4].meta.on_device = false;
    let (_dir, engine, library) = scanned(&files);
    assert!(!library.reads.iter().any(|id| id == "a2" || id == "b1"));
    assert_eq!(platform_sets(&engine), BTreeSet::from([set(&["a1", "a3"])]));
}

#[test]
fn compound_items_match_only_when_every_part_is_equal() {
    let files = vec![
        file("pair1", 0, vec![bytes(4, 30), bytes(5, 50)]),
        file("pair2", 1, vec![bytes(4, 30), bytes(5, 50)]),
        file("split", 2, vec![bytes(4, 31), bytes(5, 49)]),
        file("swapped", 3, vec![bytes(5, 50), bytes(4, 30)]),
        file("flat", 4, vec![[bytes(4, 30), bytes(5, 50)].concat()]),
    ];
    let (_dir, engine, _) = scanned(&files);
    let list = groups(&engine).unwrap();
    assert_eq!(platform_sets(&engine), BTreeSet::from([set(&["pair1", "pair2"])]));
    let pair = &list.groups[0];
    assert!(pair.members.iter().all(|m| m.item.byte_size == Some(80)));
    assert_eq!(pair.reclaimable_bytes, 80);
}

#[test]
fn a_cancelled_scan_resumes_with_only_the_unfinished_items_and_ends_with_the_same_groups() {
    let files: Vec<File> = (0..20u8)
        .map(|i| file(&format!("f{i:02}"), i64::from(i), vec![bytes(i / 3, 50)]))
        .collect();
    let (_full_dir, full, _) = scanned(&files);
    let expected = platform_sets(&full);

    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 1, &files);
    let mut first = Library::new(&files);
    let scan = first.run(&engine, Some(8));
    engine.cancel_scan(scan.clone()).unwrap();
    let refused = engine
        .submit_scan_input(scan, "anything".to_owned(), CleanScanInput::Unreadable)
        .map_err(|f| f.code)
        .unwrap_err();
    assert_eq!(refused, "command.cancelled");
    let mut second = Library::new(&files);
    second.run(&engine, None);
    let first_reads: BTreeSet<&String> = first.reads.iter().collect();
    assert!(second.reads.iter().all(|id| !first_reads.contains(id)));
    assert_eq!(first.reads.len() + second.reads.len(), 20);
    assert_eq!(platform_sets(&engine), expected);
}

#[test]
fn a_scan_interrupted_by_an_engine_restart_resumes_where_it_stopped() {
    let files: Vec<File> = (0..12u8)
        .map(|i| file(&format!("f{i:02}"), i64::from(i), vec![bytes(i / 2, 50)]))
        .collect();
    let (_full_dir, full, _) = scanned(&files);
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 1, &files);
    let mut first = Library::new(&files);
    first.run(&engine, Some(5));
    drop(engine);
    let engine = open(&dir, 7).unwrap();
    let mut second = Library::new(&files);
    second.run(&engine, None);
    assert_eq!(first.reads.len() + second.reads.len(), 12);
    assert_eq!(platform_sets(&engine), platform_sets(&full));
}

#[test]
fn a_broken_stream_marks_the_item_undecodable_without_stopping_the_scan_or_retrying_it() {
    let files = mixed_library();
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 1, &files);
    let scan = engine.start_scan(vec![CleanScanKind::Identical]).unwrap().scan_id;
    let batch = engine.next_scan_work(scan.clone(), 1).unwrap();
    let CleanScanWork::Hash {
        asset_id, platform_id, ..
    } = batch.work[0].clone()
    else {
        panic!("expected hash work");
    };
    let at = CleanPartChunk {
        part: 0,
        offset: 3,
        part_size: 40,
        last: false,
    };
    engine
        .submit_scan_input(scan.clone(), asset_id, CleanScanInput::Chunk { at, bytes: vec![0; 4] })
        .unwrap();
    engine.cancel_scan(scan).unwrap();
    let mut rest = Library::new(&files);
    rest.run(&engine, None);
    assert!(!rest.reads.contains(&platform_id));
    assert!(platform_sets(&engine).iter().all(|g| !g.contains(&platform_id)));
}

#[test]
fn a_file_that_changes_while_being_read_is_read_again_by_the_next_scan() {
    let files = mixed_library();
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 1, &files);
    let scan = engine.start_scan(vec![CleanScanKind::Identical]).unwrap().scan_id;
    let batch = engine.next_scan_work(scan.clone(), 1).unwrap();
    let CleanScanWork::Hash {
        asset_id, platform_id, ..
    } = batch.work[0].clone()
    else {
        panic!("expected hash work");
    };
    engine
        .submit_scan_input(scan.clone(), asset_id, CleanScanInput::Changed)
        .unwrap();
    engine.cancel_scan(scan).unwrap();
    let mut rest = Library::new(&files);
    rest.run(&engine, None);
    assert!(rest.reads.contains(&platform_id));
}

#[test]
fn a_chunk_over_the_size_limit_is_refused_as_too_large() {
    let files = mixed_library();
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 1, &files);
    let scan = engine.start_scan(vec![CleanScanKind::Identical]).unwrap().scan_id;
    let batch = engine.next_scan_work(scan.clone(), 1).unwrap();
    let CleanScanWork::Hash { asset_id, .. } = batch.work[0].clone() else {
        panic!("expected hash work");
    };
    let at = CleanPartChunk {
        part: 0,
        offset: 0,
        part_size: 2 << 20,
        last: false,
    };
    let refused = engine
        .submit_scan_input(
            scan,
            asset_id,
            CleanScanInput::Chunk {
                at,
                bytes: vec![0; (1 << 20) + 1],
            },
        )
        .map_err(|f| f.code)
        .unwrap_err();
    assert_eq!(refused, "clean.scan.too_large");
}

#[test]
fn the_identical_list_is_refused_until_a_scan_has_run() {
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 1, &mixed_library());
    assert_eq!(groups(&engine).unwrap_err(), "clean.group.scan_not_run");
}

#[test]
fn items_synced_after_a_scan_are_counted_as_not_yet_scanned() {
    let mut files = mixed_library();
    let (dir, engine, _) = scanned(&files);
    assert_eq!(groups(&engine).unwrap().not_scanned, 0);
    files.push(file("c1", 20, vec![bytes(9, 33)]));
    files.push(file("c2", 21, vec![bytes(9, 33)]));
    drop(engine);
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 2, &files);
    assert_eq!(groups(&engine).unwrap().not_scanned, 2);
}

#[test]
fn a_large_library_scan_never_hands_out_more_than_the_bound_at_once() {
    let mut files: Vec<File> = (0..50_000u32)
        .map(|i| {
            let mut f = file(&format!("x{i:05}"), i64::from(i), vec![]);
            f.meta.byte_size = Some(1_000 + i64::from(i));
            f.meta.part_count = 1;
            f
        })
        .collect();
    for i in 0..40u8 {
        files.push(file(&format!("d{i:02}"), 60_000 + i64::from(i), vec![bytes(i / 2, 20)]));
    }
    let (_dir, engine, library) = scanned(&files);
    assert!(library.max_in_flight <= 8);
    assert_eq!(library.reads.len(), 40);
    assert_eq!(platform_sets(&engine).len(), 20);
}

fn queue_ids(engine: &CleanEngine, queue: CleanQueue) -> Vec<String> {
    let mut snapshot = engine.start_session(queue, CleanMediaFilter::All, Vec::new()).unwrap();
    let mut seen = Vec::new();
    while let Some(next) = snapshot.next.first().cloned() {
        seen.push(next.platform_id);
        snapshot = engine
            .record_decision(snapshot.session_id.clone(), next.asset_id, CleanDecision::Skip)
            .unwrap();
    }
    seen
}

#[test]
fn screen_captures_list_only_still_captures_oldest_first() {
    let mut files = mixed_library();
    for (index, minute) in [(0, 30), (3, 10), (5, 20)] {
        files[index].meta.screen_capture = true;
        files[index].meta.captured_at_ms = 1_700_000_000_000 + minute * MINUTE_MS;
    }
    files[6].meta.screen_capture = true;
    files[6].meta.media_kind = CleanMediaKind::Video;
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 1, &files);
    assert_eq!(queue_ids(&engine, CleanQueue::ScreenCaptures), vec!["near", "b2", "a1"]);
}

#[test]
fn large_videos_list_big_videos_largest_first_then_those_of_unknown_size() {
    let sizes: BTreeMap<&str, Option<i64>> = BTreeMap::from([
        ("v_small", Some(99_999_999)),
        ("v_edge", Some(100_000_000)),
        ("v_big", Some(2_000_000_000)),
        ("v_unknown", None),
        ("photo_big", Some(3_000_000_000)),
    ]);
    let files: Vec<File> = sizes
        .iter()
        .enumerate()
        .map(|(i, (id, size))| {
            let mut f = file(id, i64::try_from(i).unwrap(), vec![vec![0]]);
            f.meta.byte_size = *size;
            if id.starts_with('v') {
                f.meta.media_kind = CleanMediaKind::Video;
                f.meta.duration_seconds = Some(10.0);
            }
            f
        })
        .collect();
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 1, &files);
    assert_eq!(
        queue_ids(&engine, CleanQueue::LargeVideos),
        vec!["v_big", "v_edge", "v_unknown"]
    );
}

#[test]
fn work_handed_out_and_not_yet_answered_counts_against_the_bound() {
    let files: Vec<File> = (0..30u8)
        .map(|i| file(&format!("f{i:02}"), i64::from(i), vec![bytes(i / 2, 20)]))
        .collect();
    let dir = tempfile::tempdir().unwrap();
    let engine = open(&dir, 7).unwrap();
    sync(&engine, 1, &files);
    let scan = engine.start_scan(vec![CleanScanKind::Identical]).unwrap().scan_id;
    let first = engine.next_scan_work(scan.clone(), 5).unwrap();
    let second = engine.next_scan_work(scan.clone(), 100).unwrap();
    let third = engine.next_scan_work(scan, 100).unwrap();
    assert_eq!((first.work.len(), second.work.len(), third.work.len()), (5, 3, 0));
    assert!(!third.finished);
}

#[test]
fn protected_copies_join_no_group_and_favourite_copies_are_always_suggested_keep() {
    let files = mixed_library();
    let (_dir, engine, _) = scanned(&files);
    let ids: HashMap<String, String> = groups(&engine)
        .unwrap()
        .groups
        .into_iter()
        .flat_map(|g| g.members)
        .map(|m| (m.item.platform_id, m.item.asset_id))
        .collect();
    let all: Vec<String> = ids.values().cloned().collect();
    let mut seed = 11_u64;
    let mut next = |bound: u64| {
        seed = seed
            .wrapping_mul(6_364_136_223_846_793_005)
            .wrapping_add(1_442_695_040_888_963_407);
        (seed >> 33) % bound
    };
    let mut shown = 0;
    for generation in 2..30 {
        let favourites: BTreeSet<String> = ids.keys().filter(|_| next(3) == 0).cloned().collect();
        let protected: BTreeSet<String> = ids.keys().filter(|_| next(4) == 0).cloned().collect();
        let mut synced = files.clone();
        for f in &mut synced {
            f.meta.favourite = favourites.contains(&f.meta.platform_id);
        }
        sync(&engine, generation, &synced);
        engine.set_protected(all.clone(), false).unwrap();
        engine
            .set_protected(protected.iter().map(|p| ids[p].clone()).collect(), true)
            .unwrap();
        for group in groups(&engine).unwrap().groups {
            shown += 1;
            assert!(group.members.len() > 1);
            assert!(!group.members.iter().all(|m| favourites.contains(&m.item.platform_id)));
            assert!(group.members.iter().any(|m| m.suggested == CleanDecision::Keep));
            for member in &group.members {
                assert!(!protected.contains(&member.item.platform_id));
                if favourites.contains(&member.item.platform_id) {
                    assert_eq!(member.suggested, CleanDecision::Keep);
                }
            }
        }
    }
    assert!(shown > 10);
}
