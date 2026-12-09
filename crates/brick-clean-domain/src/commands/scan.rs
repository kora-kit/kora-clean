use std::collections::{BTreeMap, HashMap, VecDeque};
use std::sync::{Arc, Mutex, PoisonError};

use brick_engine::sql::{Connection, OptionalExtension, params};
use brick_engine::{Command, CommandBus, CommandError, SharedStore, StorageError};
use sha2::{Digest, Sha256};
use uuid::Uuid;

use super::similarity::{Preview, PreviewCheck};
use super::{count, now};

pub const CONTENT_HASH_VERSION: i64 = 1;
pub const PREVIEW_VERSION: i64 = 1;
pub const VIDEO_FRAMES: [u32; 3] = [10, 50, 90];
pub const PHOTO_WINDOW_MS: i64 = 120_000;
pub const SCREEN_WINDOW_MS: i64 = 86_400_000;
pub const VIDEO_DURATION_PERCENT: i64 = 10;
pub const MAX_CHUNK_BYTES: usize = 1 << 20;
pub const MAX_IN_FLIGHT: u32 = 8;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[non_exhaustive]
pub enum ScanKind {
    Identical,
    LookAlike,
    ScreenLookAlike,
    VideoLookAlike,
    SoftShots,
}

impl ScanKind {
    fn as_sql(self) -> &'static str {
        match self {
            Self::Identical => "identical",
            Self::LookAlike => "look_alike",
            Self::ScreenLookAlike => "screen_look_alike",
            Self::VideoLookAlike => "video_look_alike",
            Self::SoftShots => "soft_shots",
        }
    }

    fn preview_candidates(self) -> Option<(&'static str, &'static str)> {
        match self {
            Self::Identical => None,
            Self::LookAlike => Some((LOOK_ALIKE_CANDIDATES, "gradient")),
            Self::ScreenLookAlike => Some((SCREEN_CANDIDATES, "gradient")),
            Self::VideoLookAlike => Some((VIDEO_CANDIDATES, "gradient")),
            Self::SoftShots => Some((SOFT_CANDIDATES, "sharpness")),
        }
    }
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct ScanProgress {
    pub finished: u32,
    pub total: u32,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ScanStarted {
    pub scan_id: String,
    pub progress: ScanProgress,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum ScanWork {
    Hash {
        asset_id: String,
        platform_id: String,
        part_count: u32,
    },
    Compare {
        asset_id: String,
        platform_id: String,
        reference_id: String,
        reference_platform_id: String,
        part_count: u32,
    },
    Preview {
        asset_id: String,
        platform_id: String,
        frames: Vec<u32>,
    },
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ScanBatch {
    pub work: Vec<ScanWork>,
    pub finished: bool,
    pub progress: ScanProgress,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PartChunk {
    pub part: u32,
    pub offset: u64,
    pub part_size: u64,
    pub last: bool,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum ScanInput {
    Chunk {
        at: PartChunk,
        bytes: Vec<u8>,
    },
    CompareChunk {
        at: PartChunk,
        bytes: Vec<u8>,
        reference_bytes: Vec<u8>,
    },
    Preview {
        frame: u32,
        preview: Preview,
    },
    Unreadable,
    Changed,
}

#[derive(Debug, Clone, PartialEq, Eq)]
#[non_exhaustive]
pub enum ScanRefusal {
    NoKinds,
    ScanRunning,
    UnknownScan,
    ScanCancelled,
    ScanFinished,
    UnknownItem,
    TooLarge,
}

pub struct StartScan {
    pub kinds: Vec<ScanKind>,
}

impl Command for StartScan {
    const NAME: &'static str = "clean.scan.start";
    type Output = Result<ScanStarted, ScanRefusal>;
}

pub struct NextScanWork {
    pub scan_id: String,
    pub limit: u32,
}

impl Command for NextScanWork {
    const NAME: &'static str = "clean.scan.next";
    type Output = Result<ScanBatch, ScanRefusal>;
}

pub struct SubmitScanInput {
    pub scan_id: String,
    pub asset_id: String,
    pub input: ScanInput,
}

impl Command for SubmitScanInput {
    const NAME: &'static str = "clean.scan.submit";
    type Output = Result<ScanProgress, ScanRefusal>;
}

pub struct CancelScan {
    pub scan_id: String,
}

impl Command for CancelScan {
    const NAME: &'static str = "clean.scan.cancel";
    type Output = Result<ScanProgress, ScanRefusal>;
}

#[derive(Debug, Clone)]
struct Stream {
    part_count: u32,
    part: u32,
    received: u64,
    part_size: Option<u64>,
    total: u64,
}

enum Step {
    More,
    Done(u64),
    Broken,
}

impl Stream {
    fn new(part_count: u32) -> Self {
        Self {
            part_count,
            part: 0,
            received: 0,
            part_size: None,
            total: 0,
        }
    }

    fn starts_part(&self, at: &PartChunk) -> bool {
        match self.part_size {
            None => at.part == self.part,
            Some(size) => self.received == size && at.part == self.part + 1,
        }
    }

    fn accept(&mut self, at: &PartChunk, len: u64) -> Step {
        if self.starts_part(at) {
            self.part = at.part;
            self.received = 0;
            self.part_size = Some(at.part_size);
        }
        let Some(size) = self.part_size else {
            return Step::Broken;
        };
        let end = at.offset.checked_add(len);
        if at.part != self.part || at.part >= self.part_count || size != at.part_size || at.offset != self.received {
            return Step::Broken;
        }
        match end {
            Some(end) if end <= size => {
                self.received = end;
                self.total = self.total.saturating_add(len);
            }
            _ => return Step::Broken,
        }
        if !at.last {
            return Step::More;
        }
        if self.received == size && self.part + 1 == self.part_count {
            Step::Done(self.total)
        } else {
            Step::Broken
        }
    }
}

enum Work {
    Hash {
        stream: Stream,
        hasher: Sha256,
    },
    Compare {
        reference_id: String,
        stream: Stream,
        equal: bool,
    },
    Preview {
        frames: Vec<u32>,
        received: BTreeMap<u32, [u8; 8]>,
    },
}

struct RunningScan {
    scan_id: String,
    identical: bool,
    queue: VecDeque<ScanWork>,
    compares_loaded: bool,
    outstanding: HashMap<String, Work>,
}

impl RunningScan {
    fn open(&self) -> u32 {
        len32(self.queue.len() + self.outstanding.len())
    }

    fn hashing(&self) -> bool {
        self.outstanding.values().any(|work| matches!(work, Work::Hash { .. }))
    }
}

fn len32(len: usize) -> u32 {
    u32::try_from(len).unwrap_or(u32::MAX)
}

type Memory = Arc<Mutex<Option<RunningScan>>>;

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let memory: Memory = Arc::new(Mutex::new(None));
    let (s, m) = (store.clone(), memory.clone());
    bus.register(move |command: StartScan| {
        let mut running = m.lock().unwrap_or_else(PoisonError::into_inner);
        s.command::<StartScan, _>(|store| store.transaction(|tx| start(tx, &command, &mut running)))
    })?;
    let (s, m) = (store.clone(), memory.clone());
    bus.register(move |command: NextScanWork| {
        let mut running = m.lock().unwrap_or_else(PoisonError::into_inner);
        s.command::<NextScanWork, _>(|store| store.transaction(|tx| next(tx, &command, &mut running)))
    })?;
    let (s, m) = (store.clone(), memory.clone());
    bus.register(move |command: SubmitScanInput| {
        let mut running = m.lock().unwrap_or_else(PoisonError::into_inner);
        s.command::<SubmitScanInput, _>(|store| store.transaction(|tx| submit(tx, command, &mut running)))
    })?;
    let (s, m) = (store.clone(), memory);
    bus.register(move |command: CancelScan| {
        let mut running = m.lock().unwrap_or_else(PoisonError::into_inner);
        s.command::<CancelScan, _>(|store| store.transaction(|tx| cancel(tx, &command.scan_id, &mut running)))
    })?;
    Ok(())
}

const CURRENT_HASH: &str = "f.asset_id = a.id AND f.kind = 'content_hash' AND f.version = ?1 \
     AND f.source_size IS a.byte_size AND f.source_captured_at = a.captured_at";

const HASH_CANDIDATES: &str = "FROM clean_assets a WHERE a.available = 1 AND a.frame_of IS NULL AND a.on_device = 1 \
     AND a.byte_size IS NOT NULL AND EXISTS (SELECT 1 FROM clean_assets b WHERE b.id <> a.id AND b.available = 1 AND b.frame_of IS NULL \
     AND b.on_device = 1 AND b.byte_size = a.byte_size AND b.media_kind = a.media_kind \
     AND b.compound_kind = a.compound_kind AND b.part_count = a.part_count)";

pub(crate) fn hashed_copies(connection: &Connection) -> Result<Vec<(String, String, Vec<u8>)>, StorageError> {
    let mut statement = connection.prepare(&format!(
        "WITH h AS (SELECT a.id, a.captured_at, a.first_seen_at, a.media_kind, a.compound_kind, a.part_count, \
         f.value FROM clean_assets a JOIN clean_fingerprints f ON {CURRENT_HASH} AND f.state = 'done' \
         WHERE a.available = 1 AND a.frame_of IS NULL AND a.on_device = 1), \
         r AS (SELECT h.*, ROW_NUMBER() OVER (PARTITION BY value, media_kind, compound_kind, part_count \
         ORDER BY captured_at, first_seen_at, id) AS n FROM h) \
         SELECT x.id, y.id, x.value FROM r x JOIN r y ON y.value = x.value AND y.media_kind = x.media_kind \
         AND y.compound_kind = x.compound_kind AND y.part_count = x.part_count AND y.n = 1 \
         WHERE x.n > 1 ORDER BY y.id, x.id;"
    ))?;
    let rows = statement
        .query_map(params![CONTENT_HASH_VERSION], |row| {
            Ok((row.get(0)?, row.get(1)?, row.get(2)?))
        })?
        .collect::<Result<Vec<_>, _>>()?;
    Ok(rows)
}

pub(crate) fn unscanned_count(connection: &Connection) -> Result<u32, StorageError> {
    let unscanned: i64 = connection.query_row(
        &format!(
            "SELECT COUNT(*) {HASH_CANDIDATES} AND NOT EXISTS (SELECT 1 FROM clean_fingerprints f WHERE {CURRENT_HASH} \
             AND f.state IN ('done', 'undecodable'));"
        ),
        params![CONTENT_HASH_VERSION],
        |row| row.get(0),
    )?;
    Ok(count(unscanned))
}

pub(crate) fn scan_ever_ran(connection: &Connection, kind: ScanKind) -> Result<bool, StorageError> {
    Ok(connection.query_row(
        "SELECT EXISTS (SELECT 1 FROM clean_scans WHERE instr(',' || kinds || ',', ',' || ?1 || ',') > 0);",
        params![kind.as_sql()],
        |row| row.get(0),
    )?)
}

const LOOK_ALIKE_CANDIDATES: &str = "a.available = 1 AND a.frame_of IS NULL AND a.on_device = 1 AND a.media_kind = 'photo' \
     AND a.screen_capture = 0 AND EXISTS (SELECT 1 FROM clean_assets b WHERE b.id <> a.id AND b.available = 1 AND b.frame_of IS NULL \
     AND b.on_device = 1 AND b.media_kind = 'photo' AND b.screen_capture = 0 \
     AND b.captured_at BETWEEN a.captured_at - 120000 AND a.captured_at + 120000)";

const SCREEN_CANDIDATES: &str = "a.available = 1 AND a.frame_of IS NULL AND a.on_device = 1 AND a.media_kind = 'photo' \
     AND a.screen_capture = 1 AND EXISTS (SELECT 1 FROM clean_assets b WHERE b.id <> a.id AND b.available = 1 AND b.frame_of IS NULL \
     AND b.on_device = 1 AND b.media_kind = 'photo' AND b.screen_capture = 1 \
     AND b.captured_at BETWEEN a.captured_at - 86400000 AND a.captured_at + 86400000)";

const VIDEO_CANDIDATES: &str = "a.available = 1 AND a.frame_of IS NULL AND a.on_device = 1 AND a.media_kind = 'video' \
     AND a.duration_ms > 0 AND EXISTS (SELECT 1 FROM clean_assets b WHERE b.id <> a.id AND b.available = 1 AND b.frame_of IS NULL \
     AND b.on_device = 1 AND b.media_kind = 'video' AND b.duration_ms > 0 \
     AND ABS(b.duration_ms - a.duration_ms) * 100 <= 10 * MAX(a.duration_ms, b.duration_ms))";

const SOFT_CANDIDATES: &str =
    "a.available = 1 AND a.frame_of IS NULL AND a.on_device = 1 AND a.media_kind = 'photo' AND a.screen_capture = 0";

pub(crate) fn preview_current(kind: &str) -> String {
    format!(
        "EXISTS (SELECT 1 FROM clean_fingerprints f WHERE f.asset_id = a.id AND f.kind = '{kind}' \
         AND f.version = {PREVIEW_VERSION} AND f.source_captured_at = a.captured_at AND f.source_size IS a.byte_size)"
    )
}

pub(crate) fn preview_unscanned(connection: &Connection, kind: ScanKind) -> Result<u32, StorageError> {
    let Some((candidates, fingerprint)) = kind.preview_candidates() else {
        return unscanned_count(connection);
    };
    let unscanned: i64 = connection.query_row(
        &format!(
            "SELECT COUNT(*) FROM clean_assets a WHERE {candidates} AND NOT {};",
            preview_current(fingerprint)
        ),
        [],
        |row| row.get(0),
    )?;
    Ok(count(unscanned))
}

fn preview_work(connection: &Connection, kinds: &[ScanKind]) -> Result<Vec<ScanWork>, StorageError> {
    let mut wanted: BTreeMap<(i64, String), ScanWork> = BTreeMap::new();
    for kind in kinds {
        let Some((candidates, fingerprint)) = kind.preview_candidates() else {
            continue;
        };
        let mut statement = connection.prepare(&format!(
            "SELECT a.id, a.platform_id, a.media_kind = 'video', a.captured_at FROM clean_assets a \
             WHERE {candidates} AND NOT {};",
            preview_current(fingerprint)
        ))?;
        let rows = statement.query_map([], |row| {
            Ok((
                row.get::<_, String>(0)?,
                row.get::<_, String>(1)?,
                row.get::<_, bool>(2)?,
                row.get::<_, i64>(3)?,
            ))
        })?;
        for row in rows {
            let (asset_id, platform_id, video, captured) = row?;
            wanted.entry((captured, asset_id.clone())).or_insert(ScanWork::Preview {
                asset_id,
                platform_id,
                frames: if video { VIDEO_FRAMES.to_vec() } else { Vec::new() },
            });
        }
    }
    Ok(wanted.into_values().collect())
}

fn hash_work(connection: &Connection) -> Result<VecDeque<ScanWork>, StorageError> {
    let mut statement = connection.prepare(&format!(
        "SELECT a.id, a.platform_id, a.part_count {HASH_CANDIDATES} AND NOT EXISTS (SELECT 1 FROM clean_fingerprints f \
         WHERE {CURRENT_HASH} AND f.state IN ('done', 'undecodable')) ORDER BY a.byte_size DESC, a.id;"
    ))?;
    let work = statement
        .query_map(params![CONTENT_HASH_VERSION], |row| {
            let parts: i64 = row.get(2)?;
            Ok(ScanWork::Hash {
                asset_id: row.get(0)?,
                platform_id: row.get(1)?,
                part_count: u32::try_from(parts).unwrap_or(1),
            })
        })?
        .collect::<Result<VecDeque<_>, _>>()?;
    Ok(work)
}

fn compare_pending(connection: &Connection) -> Result<Vec<(String, String)>, StorageError> {
    let mut pending = Vec::new();
    for (asset, reference, hash) in hashed_copies(connection)? {
        let checked: bool = connection.query_row(
            "SELECT EXISTS (SELECT 1 FROM clean_byte_checks WHERE asset_id = ?1 AND reference_id = ?2 \
             AND hash_version = ?3 AND hash = ?4);",
            params![asset, reference, CONTENT_HASH_VERSION, hash],
            |row| row.get(0),
        )?;
        if !checked {
            pending.push((asset, reference));
        }
    }
    Ok(pending)
}

fn reference_platform(connection: &Connection, asset_id: &str) -> Result<String, StorageError> {
    Ok(connection.query_row(
        "SELECT platform_id FROM clean_assets WHERE id = ?1;",
        params![asset_id],
        |row| row.get(0),
    )?)
}

fn compare_work(connection: &Connection) -> Result<VecDeque<ScanWork>, StorageError> {
    let mut work = VecDeque::new();
    for (asset_id, reference_id) in compare_pending(connection)? {
        let (platform_id, parts): (String, i64) = connection.query_row(
            "SELECT platform_id, part_count FROM clean_assets WHERE id = ?1;",
            params![asset_id],
            |row| Ok((row.get(0)?, row.get(1)?)),
        )?;
        work.push_back(ScanWork::Compare {
            platform_id,
            reference_platform_id: reference_platform(connection, &reference_id)?,
            asset_id,
            reference_id,
            part_count: u32::try_from(parts).unwrap_or(1),
        });
    }
    Ok(work)
}

fn progress(connection: &Connection, scan_id: &str, open: Option<u32>) -> Result<ScanProgress, StorageError> {
    if let Some(open) = open {
        connection.execute(
            "UPDATE clean_scans SET total_count = finished_count + ?2 WHERE id = ?1;",
            params![scan_id, open],
        )?;
    }
    let (finished, total) = connection.query_row(
        "SELECT finished_count, total_count FROM clean_scans WHERE id = ?1;",
        params![scan_id],
        |row| Ok((row.get::<_, i64>(0)?, row.get::<_, i64>(1)?)),
    )?;
    Ok(ScanProgress {
        finished: count(finished),
        total: count(total),
    })
}

fn scan_state(connection: &Connection, scan_id: &str) -> Result<Option<String>, StorageError> {
    Ok(connection
        .query_row(
            "SELECT state FROM clean_scans WHERE id = ?1;",
            params![scan_id],
            |row| row.get(0),
        )
        .optional()?)
}

fn running_scan<'a>(
    connection: &Connection,
    scan_id: &str,
    running: &'a mut Option<RunningScan>,
) -> Result<Result<&'a mut RunningScan, ScanRefusal>, StorageError> {
    let refusal = match scan_state(connection, scan_id)?.as_deref() {
        None => ScanRefusal::UnknownScan,
        Some("cancelled") => ScanRefusal::ScanCancelled,
        Some("finished") => ScanRefusal::ScanFinished,
        Some(_) => match running {
            Some(scan) if scan.scan_id == scan_id => return Ok(Ok(scan)),
            _ => ScanRefusal::ScanCancelled,
        },
    };
    Ok(Err(refusal))
}

fn start(
    connection: &Connection,
    command: &StartScan,
    running: &mut Option<RunningScan>,
) -> Result<Result<ScanStarted, ScanRefusal>, StorageError> {
    if command.kinds.is_empty() {
        return Ok(Err(ScanRefusal::NoKinds));
    }
    if running.is_some() {
        return Ok(Err(ScanRefusal::ScanRunning));
    }
    let ended = now();
    connection.execute(
        "UPDATE clean_scans SET state = 'cancelled', ended_at = ?1 WHERE state = 'running';",
        params![ended],
    )?;
    let mut kinds: Vec<&str> = command.kinds.iter().map(|kind| kind.as_sql()).collect();
    kinds.sort_unstable();
    kinds.dedup();
    let scan_id = Uuid::now_v7().to_string();
    connection.execute(
        "INSERT INTO clean_scans (id, kinds, state, started_at, finished_count, total_count) \
         VALUES (?1, ?2, 'running', ?3, 0, 0);",
        params![scan_id, kinds.join(","), ended],
    )?;
    let identical = command.kinds.contains(&ScanKind::Identical);
    let mut queue = if identical {
        hash_work(connection)?
    } else {
        VecDeque::new()
    };
    queue.extend(preview_work(connection, &command.kinds)?);
    let scan = RunningScan {
        scan_id: scan_id.clone(),
        identical,
        queue,
        compares_loaded: false,
        outstanding: HashMap::new(),
    };
    let progress = progress(connection, &scan_id, Some(scan.open()))?;
    *running = Some(scan);
    Ok(Ok(ScanStarted { scan_id, progress }))
}

fn next(
    connection: &Connection,
    command: &NextScanWork,
    running: &mut Option<RunningScan>,
) -> Result<Result<ScanBatch, ScanRefusal>, StorageError> {
    let scan = match running_scan(connection, &command.scan_id, running)? {
        Ok(scan) => scan,
        Err(refusal) => return Ok(Err(refusal)),
    };
    if scan.queue.is_empty() && !scan.compares_loaded && !scan.hashing() {
        if scan.identical {
            scan.queue = compare_work(connection)?;
        }
        scan.compares_loaded = true;
    }
    let room = MAX_IN_FLIGHT.saturating_sub(len32(scan.outstanding.len()));
    let take = command.limit.min(room) as usize;
    let mut work = Vec::with_capacity(take);
    while work.len() < take {
        let Some(item) = scan.queue.pop_front() else { break };
        let (asset_id, entry) = issue(&item);
        scan.outstanding.insert(asset_id, entry);
        work.push(item);
    }
    let finished = scan.compares_loaded && scan.open() == 0;
    let progress = progress(connection, &command.scan_id, Some(scan.open()))?;
    if finished {
        connection.execute(
            "UPDATE clean_scans SET state = 'finished', ended_at = ?2 WHERE id = ?1;",
            params![command.scan_id, now()],
        )?;
        *running = None;
    }
    Ok(Ok(ScanBatch {
        work,
        finished,
        progress,
    }))
}

fn issue(item: &ScanWork) -> (String, Work) {
    match item {
        ScanWork::Hash {
            asset_id, part_count, ..
        } => (
            asset_id.clone(),
            Work::Hash {
                stream: Stream::new(*part_count),
                hasher: Sha256::new(),
            },
        ),
        ScanWork::Compare {
            asset_id,
            reference_id,
            part_count,
            ..
        } => (
            asset_id.clone(),
            Work::Compare {
                reference_id: reference_id.clone(),
                stream: Stream::new(*part_count),
                equal: true,
            },
        ),
        ScanWork::Preview { asset_id, frames, .. } => (
            asset_id.clone(),
            Work::Preview {
                frames: frames.clone(),
                received: BTreeMap::new(),
            },
        ),
    }
}

enum Outcome {
    Pending,
    Hashed(Vec<u8>, u64),
    Compared(String, &'static str),
    Previewed(Vec<u8>, Option<Option<f64>>),
    Undecodable,
    Changed,
}

fn feed(work: &mut Work, input: ScanInput) -> Outcome {
    match (work, input) {
        (_, ScanInput::Unreadable) => Outcome::Undecodable,
        (_, ScanInput::Changed) => Outcome::Changed,
        (Work::Hash { stream, hasher }, ScanInput::Chunk { at, bytes }) => {
            if stream.starts_part(&at) {
                hasher.update(at.part.to_le_bytes());
                hasher.update(at.part_size.to_le_bytes());
            }
            match stream.accept(&at, bytes.len() as u64) {
                Step::More => {
                    hasher.update(&bytes);
                    Outcome::Pending
                }
                Step::Done(total) => {
                    hasher.update(&bytes);
                    Outcome::Hashed(hasher.clone().finalize().to_vec(), total)
                }
                Step::Broken => Outcome::Undecodable,
            }
        }
        (
            Work::Compare {
                reference_id,
                stream,
                equal,
            },
            ScanInput::CompareChunk {
                at,
                bytes,
                reference_bytes,
            },
        ) => {
            *equal = *equal && bytes == reference_bytes;
            match stream.accept(&at, bytes.len() as u64) {
                Step::More => Outcome::Pending,
                Step::Done(_) => Outcome::Compared(reference_id.clone(), if *equal { "equal" } else { "different" }),
                Step::Broken => Outcome::Compared(reference_id.clone(), "unreadable"),
            }
        }
        (Work::Preview { frames, received }, ScanInput::Preview { frame, preview }) => {
            feed_preview(frames, received, frame, &preview)
        }
        _ => Outcome::Undecodable,
    }
}

fn feed_preview(frames: &[u32], received: &mut BTreeMap<u32, [u8; 8]>, frame: u32, preview: &Preview) -> Outcome {
    if !matches!(preview.check(), PreviewCheck::Valid) {
        return Outcome::Undecodable;
    }
    let grey = preview.grey();
    if frames.is_empty() {
        return if frame == 0 {
            Outcome::Previewed(grey.gradient().to_vec(), Some(grey.sharpness()))
        } else {
            Outcome::Undecodable
        };
    }
    if !frames.contains(&frame) || received.insert(frame, grey.gradient()).is_some() {
        return Outcome::Undecodable;
    }
    if received.len() < frames.len() {
        return Outcome::Pending;
    }
    Outcome::Previewed(received.values().flatten().copied().collect(), None)
}

fn input_too_large(input: &ScanInput) -> bool {
    match input {
        ScanInput::Chunk { bytes, .. } => bytes.len() > MAX_CHUNK_BYTES,
        ScanInput::CompareChunk {
            bytes, reference_bytes, ..
        } => bytes.len() > MAX_CHUNK_BYTES || reference_bytes.len() > MAX_CHUNK_BYTES,
        ScanInput::Preview { preview, .. } => matches!(preview.check(), PreviewCheck::TooLarge),
        ScanInput::Unreadable | ScanInput::Changed => false,
    }
}

fn submit(
    connection: &Connection,
    command: SubmitScanInput,
    running: &mut Option<RunningScan>,
) -> Result<Result<ScanProgress, ScanRefusal>, StorageError> {
    let scan = match running_scan(connection, &command.scan_id, running)? {
        Ok(scan) => scan,
        Err(refusal) => return Ok(Err(refusal)),
    };
    let too_large = input_too_large(&command.input);
    let input = if too_large {
        ScanInput::Unreadable
    } else {
        command.input
    };
    let Some(work) = scan.outstanding.get_mut(&command.asset_id) else {
        return Ok(Err(ScanRefusal::UnknownItem));
    };
    let is_compare = matches!(work, Work::Compare { .. });
    let is_preview = matches!(work, Work::Preview { .. });
    let outcome = match (feed(work, input), is_compare) {
        (Outcome::Undecodable, true) => match work {
            Work::Compare { reference_id, .. } => Outcome::Compared(reference_id.clone(), "unreadable"),
            Work::Hash { .. } | Work::Preview { .. } => Outcome::Undecodable,
        },
        (outcome, _) => outcome,
    };
    if matches!(outcome, Outcome::Pending) {
        return Ok(Ok(progress(connection, &command.scan_id, None)?));
    }
    scan.outstanding.remove(&command.asset_id);
    if is_preview {
        record_preview(connection, &command.asset_id, outcome)?;
    } else {
        record(connection, &command.asset_id, outcome)?;
    }
    connection.execute(
        "UPDATE clean_scans SET finished_count = finished_count + 1 WHERE id = ?1;",
        params![command.scan_id],
    )?;
    let progress = progress(connection, &command.scan_id, Some(scan.open()))?;
    Ok(if too_large {
        Err(ScanRefusal::TooLarge)
    } else {
        Ok(progress)
    })
}

fn record(connection: &Connection, asset_id: &str, outcome: Outcome) -> Result<(), StorageError> {
    let (size, captured): (Option<i64>, i64) = connection.query_row(
        "SELECT byte_size, captured_at FROM clean_assets WHERE id = ?1;",
        params![asset_id],
        |row| Ok((row.get(0)?, row.get(1)?)),
    )?;
    let matches_size = |total: u64| size.and_then(|s| u64::try_from(s).ok()) == Some(total);
    match outcome {
        Outcome::Pending | Outcome::Previewed(..) => Ok(()),
        Outcome::Hashed(hash, total) if matches_size(total) => store_hash(connection, asset_id, "done", Some(hash)),
        Outcome::Hashed(..) | Outcome::Changed => store_hash(connection, asset_id, "skipped", None),
        Outcome::Undecodable => store_hash(connection, asset_id, "undecodable", None),
        Outcome::Compared(reference_id, result) => {
            let hash: Option<Vec<u8>> = connection
                .query_row(
                    "SELECT value FROM clean_fingerprints WHERE asset_id = ?1 AND kind = 'content_hash' \
                     AND version = ?2 AND state = 'done' AND source_size IS ?3 AND source_captured_at = ?4;",
                    params![asset_id, CONTENT_HASH_VERSION, size, captured],
                    |row| row.get(0),
                )
                .optional()?;
            let Some(hash) = hash else { return Ok(()) };
            connection.execute(
                "INSERT INTO clean_byte_checks (asset_id, reference_id, hash_version, hash, result, checked_at) \
                 VALUES (?1, ?2, ?3, ?4, ?5, ?6) ON CONFLICT (asset_id, reference_id, hash_version) DO UPDATE SET \
                 hash = excluded.hash, result = excluded.result, checked_at = excluded.checked_at;",
                params![asset_id, reference_id, CONTENT_HASH_VERSION, hash, result, now()],
            )?;
            Ok(())
        }
    }
}

fn record_preview(connection: &Connection, asset_id: &str, outcome: Outcome) -> Result<(), StorageError> {
    let photo: bool = connection.query_row(
        "SELECT media_kind = 'photo' FROM clean_assets WHERE id = ?1;",
        params![asset_id],
        |row| row.get(0),
    )?;
    match outcome {
        Outcome::Previewed(gradient, sharpness) => {
            store_preview(connection, asset_id, "gradient", "done", Some(gradient), None)?;
            if let Some(score) = sharpness {
                let state = if score.is_some() { "done" } else { "skipped" };
                store_preview(connection, asset_id, "sharpness", state, None, score)?;
            }
        }
        Outcome::Undecodable | Outcome::Hashed(..) | Outcome::Compared(..) => {
            store_preview(connection, asset_id, "gradient", "undecodable", None, None)?;
            if photo {
                store_preview(connection, asset_id, "sharpness", "undecodable", None, None)?;
            }
        }
        Outcome::Pending | Outcome::Changed => {}
    }
    Ok(())
}

fn store_preview(
    connection: &Connection,
    asset_id: &str,
    kind: &str,
    state: &str,
    value: Option<Vec<u8>>,
    score: Option<f64>,
) -> Result<(), StorageError> {
    connection.execute(
        "INSERT INTO clean_fingerprints (asset_id, kind, version, state, value, score, source_size, \
         source_captured_at, computed_at) SELECT id, ?2, ?3, ?4, ?5, ?6, byte_size, captured_at, ?7 \
         FROM clean_assets WHERE id = ?1 ON CONFLICT (asset_id, kind, version) DO UPDATE SET state = excluded.state, \
         value = excluded.value, score = excluded.score, source_size = excluded.source_size, \
         source_captured_at = excluded.source_captured_at, computed_at = excluded.computed_at;",
        params![asset_id, kind, PREVIEW_VERSION, state, value, score, now()],
    )?;
    Ok(())
}

fn store_hash(connection: &Connection, asset_id: &str, state: &str, hash: Option<Vec<u8>>) -> Result<(), StorageError> {
    connection.execute(
        "INSERT INTO clean_fingerprints (asset_id, kind, version, state, value, score, source_size, \
         source_captured_at, computed_at) SELECT id, 'content_hash', ?2, ?3, ?4, NULL, byte_size, captured_at, ?5 \
         FROM clean_assets WHERE id = ?1 ON CONFLICT (asset_id, kind, version) DO UPDATE SET state = excluded.state, \
         value = excluded.value, source_size = excluded.source_size, \
         source_captured_at = excluded.source_captured_at, computed_at = excluded.computed_at;",
        params![asset_id, CONTENT_HASH_VERSION, state, hash, now()],
    )?;
    Ok(())
}

fn cancel(
    connection: &Connection,
    scan_id: &str,
    running: &mut Option<RunningScan>,
) -> Result<Result<ScanProgress, ScanRefusal>, StorageError> {
    match scan_state(connection, scan_id)?.as_deref() {
        None => return Ok(Err(ScanRefusal::UnknownScan)),
        Some("running") => {
            connection.execute(
                "UPDATE clean_scans SET state = 'cancelled', ended_at = ?2 WHERE id = ?1;",
                params![scan_id, now()],
            )?;
        }
        Some(_) => {}
    }
    if running.as_ref().is_some_and(|scan| scan.scan_id == scan_id) {
        *running = None;
    }
    Ok(Ok(progress(connection, scan_id, None)?))
}
