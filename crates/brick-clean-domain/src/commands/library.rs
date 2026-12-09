use brick_engine::sql::{OptionalExtension, Transaction, params};
use brick_engine::{Command, CommandBus, CommandError, SharedStore, StorageError};
use std::collections::HashSet;
use uuid::Uuid;

use super::now;

pub const MAX_PAGE_ITEMS: usize = 1_000;
const MAX_ID_BYTES: usize = 512;
const MAX_PARTS: i64 = 64;
const MAX_DURATION_SECONDS: f64 = 1.0e9;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum MediaKind {
    Photo,
    Video,
}

impl MediaKind {
    pub(crate) fn as_sql(self) -> &'static str {
        match self {
            Self::Photo => "photo",
            Self::Video => "video",
        }
    }

    pub(crate) fn from_sql(value: &str) -> Option<Self> {
        match value {
            "photo" => Some(Self::Photo),
            "video" => Some(Self::Video),
            _ => None,
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CompoundKind {
    Single,
    LivePair,
    Burst,
    RawPair,
    MotionPhoto,
}

impl CompoundKind {
    pub(crate) fn from_sql(value: &str) -> Option<Self> {
        [
            Self::Single,
            Self::LivePair,
            Self::Burst,
            Self::RawPair,
            Self::MotionPhoto,
        ]
        .into_iter()
        .find(|kind| kind.as_sql() == value)
    }

    fn as_sql(self) -> &'static str {
        match self {
            Self::Single => "single",
            Self::LivePair => "live_pair",
            Self::Burst => "burst",
            Self::RawPair => "raw_pair",
            Self::MotionPhoto => "motion_photo",
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum AccessLevel {
    None,
    Denied,
    Restricted,
    Partial,
    Full,
}

impl AccessLevel {
    fn sees_library(self) -> bool {
        matches!(self, Self::Partial | Self::Full)
    }
}

#[derive(Debug, Clone, PartialEq)]
pub struct AssetMetadata {
    pub platform_id: String,
    pub media_kind: MediaKind,
    pub compound_kind: CompoundKind,
    pub part_count: i64,
    pub captured_at_ms: i64,
    pub pixel_width: i64,
    pub pixel_height: i64,
    pub duration_seconds: Option<f64>,
    pub byte_size: Option<i64>,
    pub on_device: bool,
    pub screen_capture: bool,
    pub burst_key: Option<String>,
    pub favourite: bool,
}

pub struct SyncLibraryPage {
    pub generation: i64,
    pub access: AccessLevel,
    pub items: Vec<AssetMetadata>,
    pub last: bool,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct SyncCounts {
    pub added: u32,
    pub changed: u32,
    pub unavailable: u32,
}

#[derive(Debug, Clone, PartialEq, Eq)]
#[non_exhaustive]
pub enum LibraryRefusal {
    InvalidPage(String),
    StaleGeneration,
}

impl Command for SyncLibraryPage {
    const NAME: &'static str = "clean.library.sync";
    type Output = Result<SyncCounts, LibraryRefusal>;
}

pub struct ReadLibraryStatus;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct LibraryStatus {
    pub generation: i64,
    pub sync_complete: bool,
    pub available_photos: u32,
    pub available_videos: u32,
}

impl Command for ReadLibraryStatus {
    const NAME: &'static str = "clean.library.status";
    type Output = LibraryStatus;
}

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let s = store.clone();
    bus.register(move |page: SyncLibraryPage| sync_page(&s, page))?;
    let s = store.clone();
    bus.register(move |_: ReadLibraryStatus| read_status(&s))?;
    Ok(())
}

struct Row {
    platform_id: String,
    media_kind: &'static str,
    compound_kind: &'static str,
    part_count: i64,
    captured_at: i64,
    pixel_width: i64,
    pixel_height: i64,
    duration_ms: Option<i64>,
    byte_size: Option<i64>,
    on_device: bool,
    screen_capture: bool,
    burst_key: Option<String>,
    favourite: bool,
}

fn invalid(reason: &str) -> LibraryRefusal {
    LibraryRefusal::InvalidPage(reason.to_owned())
}

fn validate(page: &SyncLibraryPage) -> Result<Vec<Row>, LibraryRefusal> {
    if page.generation < 1 {
        return Err(invalid("the generation starts at 1"));
    }
    if page.items.len() > MAX_PAGE_ITEMS {
        return Err(invalid("a page holds at most 1000 items"));
    }
    if !page.access.sees_library() && !page.items.is_empty() {
        return Err(invalid("without access a page holds no items"));
    }
    let mut seen = HashSet::with_capacity(page.items.len());
    page.items
        .iter()
        .map(|item| {
            if !seen.insert(item.platform_id.as_str()) {
                return Err(invalid("a page repeats an item"));
            }
            to_row(item)
        })
        .collect()
}

fn to_row(item: &AssetMetadata) -> Result<Row, LibraryRefusal> {
    if item.platform_id.is_empty() || item.platform_id.len() > MAX_ID_BYTES {
        return Err(invalid("an item id is empty or too long"));
    }
    if item.burst_key.as_ref().is_some_and(|key| key.len() > MAX_ID_BYTES) {
        return Err(invalid("a burst key is too long"));
    }
    if !(1..=MAX_PARTS).contains(&item.part_count) {
        return Err(invalid("an item has an impossible part count"));
    }
    if item.pixel_width < 0 || item.pixel_height < 0 || item.byte_size.is_some_and(|size| size < 0) {
        return Err(invalid("an item has a negative size or dimension"));
    }
    let duration_ms = match item.duration_seconds {
        None => None,
        Some(seconds) if seconds.is_finite() && (0.0..=MAX_DURATION_SECONDS).contains(&seconds) => {
            Some((seconds * 1000.0).round() as i64)
        }
        Some(_) => return Err(invalid("an item has an impossible duration")),
    };
    Ok(Row {
        platform_id: item.platform_id.clone(),
        media_kind: item.media_kind.as_sql(),
        compound_kind: item.compound_kind.as_sql(),
        part_count: item.part_count,
        captured_at: item.captured_at_ms,
        pixel_width: item.pixel_width,
        pixel_height: item.pixel_height,
        duration_ms,
        byte_size: item.byte_size,
        on_device: item.on_device,
        screen_capture: item.screen_capture,
        burst_key: item.burst_key.clone(),
        favourite: item.favourite,
    })
}

fn sync_page(store: &SharedStore, page: SyncLibraryPage) -> Result<Result<SyncCounts, LibraryRefusal>, CommandError> {
    let rows = match validate(&page) {
        Ok(rows) => rows,
        Err(refusal) => return Ok(Err(refusal)),
    };
    store.command::<SyncLibraryPage, _>(|store| {
        store.transaction(|tx| {
            let (current, completed) = tx.query_row(
                "SELECT generation, completed FROM clean_library_sync WHERE id = 1;",
                [],
                |row| Ok((row.get::<_, i64>(0)?, row.get::<_, bool>(1)?)),
            )?;
            let continuing = page.generation == current && !completed;
            let starting = page.generation == current.saturating_add(1);
            if page.generation <= current && !continuing {
                return Ok(Err(LibraryRefusal::StaleGeneration));
            }
            if !continuing && !starting {
                return Ok(Err(invalid("a sync generation was skipped")));
            }
            let mut counts = SyncCounts::default();
            for row in &rows {
                let applied = apply_row(tx, row, page.generation)?;
                let favourite_moved = tx.execute(
                    "UPDATE clean_assets SET favourite = ?2 WHERE platform_id = ?1 AND favourite <> ?2;",
                    params![row.platform_id, row.favourite],
                )? > 0;
                let applied = match applied {
                    Applied::Same if favourite_moved => Applied::Changed,
                    other => other,
                };
                match applied {
                    Applied::Added => counts.added += 1,
                    Applied::Changed => counts.changed += 1,
                    Applied::Same => {}
                }
            }
            super::conversion::apply_pending_protects(tx)?;
            if page.last {
                let gone = tx.execute(
                    "UPDATE clean_assets SET available = 0 WHERE available = 1 AND frame_of IS NULL AND last_seen_generation < ?1;",
                    params![page.generation],
                )?;
                counts.unavailable = u32::try_from(gone).unwrap_or(u32::MAX);
                tx.execute(
                    "UPDATE clean_assets SET available = 0 WHERE available = 1 AND frame_of IN \
                     (SELECT id FROM clean_assets WHERE frame_of IS NULL AND available = 0);",
                    [],
                )?;
            }
            tx.execute(
                "UPDATE clean_library_sync SET generation = ?1, completed = ?2 WHERE id = 1;",
                params![page.generation, page.last],
            )?;
            Ok(Ok(counts))
        })
    })
}

enum Applied {
    Added,
    Changed,
    Same,
}

type Stored = (
    String,
    bool,
    String,
    String,
    i64,
    i64,
    i64,
    i64,
    Option<i64>,
    Option<i64>,
    bool,
    bool,
    Option<String>,
);

fn apply_row(tx: &Transaction<'_>, row: &Row, generation: i64) -> Result<Applied, StorageError> {
    let stored: Option<Stored> = tx
        .query_row(
            "SELECT id, available, media_kind, compound_kind, part_count, captured_at, pixel_width, pixel_height, \
             duration_ms, byte_size, on_device, screen_capture, burst_key FROM clean_assets WHERE platform_id = ?1;",
            params![row.platform_id],
            |r| {
                Ok((
                    r.get(0)?,
                    r.get(1)?,
                    r.get(2)?,
                    r.get(3)?,
                    r.get(4)?,
                    r.get(5)?,
                    r.get(6)?,
                    r.get(7)?,
                    r.get(8)?,
                    r.get(9)?,
                    r.get(10)?,
                    r.get(11)?,
                    r.get(12)?,
                ))
            },
        )
        .optional()?;
    let Some(stored) = stored else {
        tx.execute(
            "INSERT INTO clean_assets (id, platform_id, media_kind, compound_kind, part_count, captured_at, \
             pixel_width, pixel_height, duration_ms, byte_size, on_device, screen_capture, burst_key, available, \
             last_seen_generation, first_seen_at) \
             VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12, ?13, 1, ?14, ?15);",
            params![
                Uuid::now_v7().to_string(),
                row.platform_id,
                row.media_kind,
                row.compound_kind,
                row.part_count,
                row.captured_at,
                row.pixel_width,
                row.pixel_height,
                row.duration_ms,
                row.byte_size,
                row.on_device,
                row.screen_capture,
                row.burst_key,
                generation,
                now(),
            ],
        )?;
        return Ok(Applied::Added);
    };
    let fresh = (
        row.media_kind.to_owned(),
        row.compound_kind.to_owned(),
        row.part_count,
        row.captured_at,
        row.pixel_width,
        row.pixel_height,
        row.duration_ms,
        row.byte_size,
        row.on_device,
        row.screen_capture,
        row.burst_key.clone(),
    );
    let (id, was_available, kind, compound, parts, captured, width, height, duration, size, local, capture, burst) =
        stored;
    let same = fresh
        == (
            kind, compound, parts, captured, width, height, duration, size, local, capture, burst,
        );
    tx.execute(
        "UPDATE clean_assets SET media_kind = ?2, compound_kind = ?3, part_count = ?4, captured_at = ?5, \
         pixel_width = ?6, pixel_height = ?7, duration_ms = ?8, byte_size = ?9, on_device = ?10, \
         screen_capture = ?11, burst_key = ?12, available = 1, last_seen_generation = ?13 WHERE id = ?1;",
        params![
            id,
            row.media_kind,
            row.compound_kind,
            row.part_count,
            row.captured_at,
            row.pixel_width,
            row.pixel_height,
            row.duration_ms,
            row.byte_size,
            row.on_device,
            row.screen_capture,
            row.burst_key,
            generation,
        ],
    )?;
    Ok(match (was_available, same) {
        (false, _) => Applied::Added,
        (true, false) => Applied::Changed,
        (true, true) => Applied::Same,
    })
}

fn read_status(store: &SharedStore) -> Result<LibraryStatus, CommandError> {
    store.command::<ReadLibraryStatus, _>(|store| {
        let connection = store.connection();
        let (generation, completed) = connection.query_row(
            "SELECT generation, completed FROM clean_library_sync WHERE id = 1;",
            [],
            |row| Ok((row.get::<_, i64>(0)?, row.get::<_, bool>(1)?)),
        )?;
        let count = |kind: &str| -> Result<u32, StorageError> {
            let n: i64 = connection.query_row(
                "SELECT COUNT(*) FROM clean_assets WHERE available = 1 AND frame_of IS NULL AND media_kind = ?1;",
                params![kind],
                |row| row.get(0),
            )?;
            Ok(u32::try_from(n).unwrap_or(u32::MAX))
        };
        Ok(LibraryStatus {
            generation,
            sync_complete: completed,
            available_photos: count(MediaKind::Photo.as_sql())?,
            available_videos: count(MediaKind::Video.as_sql())?,
        })
    })
}
