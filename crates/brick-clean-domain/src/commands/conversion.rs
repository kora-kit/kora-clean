use brick_engine::sql::{Connection, OptionalExtension, params};
use brick_engine::{Command, CommandBus, CommandError, SharedStore, StorageError};
use uuid::Uuid;

use super::now;
use super::review::{DecisionValue, ReviewRefusal, asset_locked, insert_decision, open_session};

const AUDIO_BITRATE: i64 = 128_000;
const MIN_GAIN_PERCENT: i64 = 20;
const MAX_CODE_BYTES: usize = 64;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[non_exhaustive]
pub enum ConversionKind {
    VideoCompression,
    PairedStill,
}

impl ConversionKind {
    fn as_sql(self) -> &'static str {
        match self {
            Self::VideoCompression => "video_compression",
            Self::PairedStill => "paired_still",
        }
    }
}

pub struct PlanConversion {
    pub session_id: String,
    pub asset_id: String,
    pub kind: ConversionKind,
    pub free_bytes: Option<i64>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ConversionPlan {
    pub plan_id: String,
    pub original_size: Option<i64>,
    pub estimated_size: Option<i64>,
    pub video_bitrate: u32,
    pub short_side: u32,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[non_exhaustive]
pub enum NotConvertible {
    WrongKind,
    LittleToGain,
    UnknownSize,
}

#[derive(Debug, Clone, PartialEq, Eq)]
#[non_exhaustive]
pub enum ConversionRefusal {
    Review(ReviewRefusal),
    NotOnDevice,
    NotConvertible(NotConvertible),
    NotEnoughSpace,
    UnknownPlan,
    AlreadyRecorded,
    NewItemNotSmaller,
    InvalidReport,
    NotWritten,
}

impl Command for PlanConversion {
    const NAME: &'static str = "clean.conversion.plan";
    type Output = Result<ConversionPlan, ConversionRefusal>;
}

#[derive(Debug, Clone, PartialEq, Eq)]
#[non_exhaustive]
pub enum ConversionReport {
    Written { platform_id: String, byte_size: i64 },
    Failed { code: String },
}

pub struct RecordConversion {
    pub plan_id: String,
    pub report: ConversionReport,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ConversionRecorded {
    pub written: bool,
    pub tray_count: u32,
}

impl Command for RecordConversion {
    const NAME: &'static str = "clean.conversion.record";
    type Output = Result<ConversionRecorded, ConversionRefusal>;
}

pub struct ProtectNewItem {
    pub plan_id: String,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[non_exhaustive]
pub enum NewItemProtection {
    Protected,
    WhenSynced,
}

impl Command for ProtectNewItem {
    const NAME: &'static str = "clean.conversion.protect";
    type Output = Result<NewItemProtection, ConversionRefusal>;
}

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let s = store.clone();
    bus.register(move |command: PlanConversion| {
        s.command::<PlanConversion, _>(|store| store.transaction(|tx| plan(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |command: RecordConversion| {
        s.command::<RecordConversion, _>(|store| store.transaction(|tx| record(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |command: ProtectNewItem| {
        s.command::<ProtectNewItem, _>(|store| store.transaction(|tx| protect(tx, &command.plan_id)))
    })?;
    Ok(())
}

struct Original {
    media_kind: String,
    compound_kind: String,
    width: i64,
    height: i64,
    duration_ms: Option<i64>,
    byte_size: Option<i64>,
    on_device: bool,
    available: bool,
    frame: bool,
}

fn original(connection: &Connection, asset_id: &str) -> Result<Option<Original>, StorageError> {
    Ok(connection
        .query_row(
            "SELECT media_kind, compound_kind, pixel_width, pixel_height, duration_ms, byte_size, on_device, \
             available, frame_of IS NOT NULL FROM clean_assets WHERE id = ?1;",
            params![asset_id],
            |row| {
                Ok(Original {
                    media_kind: row.get(0)?,
                    compound_kind: row.get(1)?,
                    width: row.get(2)?,
                    height: row.get(3)?,
                    duration_ms: row.get(4)?,
                    byte_size: row.get(5)?,
                    on_device: row.get(6)?,
                    available: row.get(7)?,
                    frame: row.get(8)?,
                })
            },
        )
        .optional()?)
}

pub(crate) fn target(short_side: i64) -> (u32, u32) {
    match short_side {
        s if s >= 1080 => (6_000_000, 1080),
        s if s >= 720 => (3_500_000, 720),
        s => (1_500_000, u32::try_from(s.max(2)).unwrap_or(2)),
    }
}

fn plan(
    connection: &Connection,
    command: &PlanConversion,
) -> Result<Result<ConversionPlan, ConversionRefusal>, StorageError> {
    if let Err(refusal) = open_session(connection, &command.session_id)? {
        return Ok(Err(ConversionRefusal::Review(refusal)));
    }
    let Some(item) = original(connection, &command.asset_id)? else {
        return Ok(Err(ConversionRefusal::Review(ReviewRefusal::UnknownItem)));
    };
    if !item.available {
        return Ok(Err(ConversionRefusal::Review(ReviewRefusal::ItemUnavailable)));
    }
    if !item.on_device {
        return Ok(Err(ConversionRefusal::NotOnDevice));
    }
    if asset_locked(connection, &command.asset_id)? {
        return Ok(Err(ConversionRefusal::Review(ReviewRefusal::ItemLocked)));
    }
    let short = item.width.min(item.height);
    let (bitrate, short_side) = target(short);
    let estimated = match command.kind {
        ConversionKind::VideoCompression => {
            if item.frame || item.media_kind != "video" || item.compound_kind != "single" {
                return Ok(Err(ConversionRefusal::NotConvertible(NotConvertible::WrongKind)));
            }
            let (Some(size), Some(duration)) = (item.byte_size, item.duration_ms) else {
                return Ok(Err(ConversionRefusal::NotConvertible(NotConvertible::UnknownSize)));
            };
            let estimate = duration.saturating_mul(i64::from(bitrate) + AUDIO_BITRATE) / 8_000;
            if estimate.saturating_mul(100) > size.saturating_mul(100 - MIN_GAIN_PERCENT) {
                return Ok(Err(ConversionRefusal::NotConvertible(NotConvertible::LittleToGain)));
            }
            Some(estimate)
        }
        ConversionKind::PairedStill => {
            if item.frame || item.compound_kind != "live_pair" {
                return Ok(Err(ConversionRefusal::NotConvertible(NotConvertible::WrongKind)));
            }
            None
        }
    };
    if let (Some(free), Some(needed)) = (command.free_bytes, estimated.or(item.byte_size))
        && free < needed
    {
        return Ok(Err(ConversionRefusal::NotEnoughSpace));
    }
    let plan_id = Uuid::now_v7().to_string();
    connection.execute(
        "INSERT INTO clean_conversions (id, session_id, asset_id, kind, original_size, estimated_size, state, created_at) \
         VALUES (?1, ?2, ?3, ?4, ?5, ?6, 'planned', ?7);",
        params![plan_id, command.session_id, command.asset_id, command.kind.as_sql(), item.byte_size, estimated, now()],
    )?;
    Ok(Ok(ConversionPlan {
        plan_id,
        original_size: item.byte_size,
        estimated_size: estimated,
        video_bitrate: bitrate,
        short_side,
    }))
}

fn record(
    connection: &Connection,
    command: &RecordConversion,
) -> Result<Result<ConversionRecorded, ConversionRefusal>, StorageError> {
    let row: Option<(String, String, String, Option<i64>)> = connection
        .query_row(
            "SELECT session_id, asset_id, state, original_size FROM clean_conversions WHERE id = ?1;",
            params![command.plan_id],
            |row| Ok((row.get(0)?, row.get(1)?, row.get(2)?, row.get(3)?)),
        )
        .optional()?;
    let Some((session_id, asset_id, state, original_size)) = row else {
        return Ok(Err(ConversionRefusal::UnknownPlan));
    };
    if state != "planned" {
        return Ok(Err(ConversionRefusal::AlreadyRecorded));
    }
    let (platform_id, byte_size) = match &command.report {
        ConversionReport::Failed { code } => {
            let code: String = code.chars().take(MAX_CODE_BYTES).collect();
            fail(connection, &command.plan_id, &code)?;
            return Ok(Ok(ConversionRecorded {
                written: false,
                tray_count: tray_count(connection, &session_id)?,
            }));
        }
        ConversionReport::Written { platform_id, byte_size } => (platform_id, *byte_size),
    };
    if platform_id.is_empty() || byte_size < 0 {
        return Ok(Err(ConversionRefusal::InvalidReport));
    }
    let same: bool = connection.query_row(
        "SELECT EXISTS (SELECT 1 FROM clean_assets WHERE id = ?1 AND platform_id = ?2);",
        params![asset_id, platform_id],
        |row| row.get(0),
    )?;
    if same || original_size.is_some_and(|size| byte_size >= size) {
        fail(connection, &command.plan_id, "new_item_not_smaller")?;
        return Ok(Err(ConversionRefusal::NewItemNotSmaller));
    }
    let usable = open_session(connection, &session_id)?.is_ok()
        && connection.query_row(
            "SELECT available FROM clean_assets WHERE id = ?1;",
            params![asset_id],
            |row| row.get::<_, bool>(0),
        )?
        && !asset_locked(connection, &asset_id)?;
    connection.execute(
        "UPDATE clean_conversions SET state = 'written', new_platform_id = ?2, new_size = ?3, recorded_at = ?4 \
         WHERE id = ?1;",
        params![command.plan_id, platform_id, byte_size, now()],
    )?;
    if usable {
        insert_decision(connection, &session_id, &asset_id, DecisionValue::Remove, None)?;
    }
    Ok(Ok(ConversionRecorded {
        written: true,
        tray_count: tray_count(connection, &session_id)?,
    }))
}

fn fail(connection: &Connection, plan_id: &str, code: &str) -> Result<(), StorageError> {
    connection.execute(
        "UPDATE clean_conversions SET state = 'failed', failure = ?2, recorded_at = ?3 WHERE id = ?1;",
        params![plan_id, code, now()],
    )?;
    Ok(())
}

fn tray_count(connection: &Connection, session_id: &str) -> Result<u32, StorageError> {
    Ok(super::review::tray_items(connection, session_id)?
        .len()
        .try_into()
        .unwrap_or(u32::MAX))
}

fn protect(
    connection: &Connection,
    plan_id: &str,
) -> Result<Result<NewItemProtection, ConversionRefusal>, StorageError> {
    let state: Option<String> = connection
        .query_row(
            "SELECT state FROM clean_conversions WHERE id = ?1;",
            params![plan_id],
            |row| row.get(0),
        )
        .optional()?;
    match state.as_deref() {
        None => return Ok(Err(ConversionRefusal::UnknownPlan)),
        Some("written") => {}
        Some(_) => return Ok(Err(ConversionRefusal::NotWritten)),
    }
    connection.execute(
        "UPDATE clean_conversions SET protect_new = 1 WHERE id = ?1;",
        params![plan_id],
    )?;
    apply_pending_protects(connection)?;
    let protected: bool = connection.query_row(
        "SELECT EXISTS (SELECT 1 FROM clean_conversions c JOIN clean_assets a ON a.platform_id = c.new_platform_id \
         JOIN clean_protect_marks p ON p.asset_id = a.id WHERE c.id = ?1);",
        params![plan_id],
        |row| row.get(0),
    )?;
    Ok(Ok(if protected {
        NewItemProtection::Protected
    } else {
        NewItemProtection::WhenSynced
    }))
}

pub(crate) fn apply_pending_protects(connection: &Connection) -> Result<(), StorageError> {
    connection.execute(
        "INSERT OR IGNORE INTO clean_protect_marks (asset_id, created_at) \
         SELECT a.id, ?1 FROM clean_conversions c JOIN clean_assets a ON a.platform_id = c.new_platform_id \
         WHERE c.protect_new = 1 AND c.state = 'written';",
        params![now()],
    )?;
    connection.execute(
        "UPDATE clean_conversions SET protect_new = 0 WHERE protect_new = 1 AND state = 'written' \
         AND EXISTS (SELECT 1 FROM clean_assets a WHERE a.platform_id = clean_conversions.new_platform_id);",
        [],
    )?;
    Ok(())
}
