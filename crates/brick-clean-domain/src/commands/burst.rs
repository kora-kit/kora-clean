use std::collections::BTreeSet;

use brick_engine::sql::{Connection, OptionalExtension, params};
use brick_engine::{Command, CommandBus, CommandError, SharedStore, StorageError};
use uuid::Uuid;

use super::now;
use super::review::{
    DecisionValue, ITEM_COLUMNS, QueueItem, ReviewRefusal, asset_locked, current_decision, insert_decision,
    item_from_row, open_session, tray_items,
};
use super::similarity::{Preview, PreviewCheck};

const MAX_FRAMES: usize = 500;
const MAX_GONE: usize = 5_000;

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct BurstFrameInput {
    pub platform_id: String,
    pub user_picked: bool,
    pub captured_at_ms: i64,
    pub pixel_width: i64,
    pub pixel_height: i64,
    pub byte_size: Option<i64>,
    pub preview: Option<Preview>,
}

pub struct OpenBurst {
    pub session_id: String,
    pub burst_asset_id: String,
    pub frames: Vec<BurstFrameInput>,
}

#[derive(Debug, Clone, PartialEq)]
pub struct BurstFrame {
    pub item: QueueItem,
    pub user_picked: bool,
    pub suggest_keep: bool,
}

#[derive(Debug, Clone, PartialEq)]
pub struct BurstPicker {
    pub representative: QueueItem,
    pub frames: Vec<BurstFrame>,
    pub best_shot: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
#[non_exhaustive]
pub enum BurstRefusal {
    Review(ReviewRefusal),
    NotABurst,
    BurstDecidedRemove,
    TooManyFrames,
    NotAFrame,
}

impl Command for OpenBurst {
    const NAME: &'static str = "clean.burst.open";
    type Output = Result<BurstPicker, BurstRefusal>;
}

pub struct ResolveBurst {
    pub session_id: String,
    pub burst_asset_id: String,
    pub remove: Vec<String>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct BurstResolution {
    pub kept: u32,
    pub removed: u32,
}

impl Command for ResolveBurst {
    const NAME: &'static str = "clean.burst.resolve";
    type Output = Result<BurstResolution, BurstRefusal>;
}

pub struct ListTrayFrames {
    pub session_id: String,
}

impl Command for ListTrayFrames {
    const NAME: &'static str = "clean.frame.list";
    type Output = Result<Vec<String>, BurstRefusal>;
}

pub struct MarkFramesGone {
    pub platform_ids: Vec<String>,
}

impl Command for MarkFramesGone {
    const NAME: &'static str = "clean.frame.mark_gone";
    type Output = Result<u32, BurstRefusal>;
}

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let s = store.clone();
    bus.register(move |command: OpenBurst| {
        s.command::<OpenBurst, _>(|store| store.transaction(|tx| open(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |command: ResolveBurst| {
        s.command::<ResolveBurst, _>(|store| store.transaction(|tx| resolve(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |command: ListTrayFrames| {
        s.command::<ListTrayFrames, _>(|store| tray_frames(store.connection(), &command.session_id))
    })?;
    let s = store.clone();
    bus.register(move |command: MarkFramesGone| {
        s.command::<MarkFramesGone, _>(|store| store.transaction(|tx| mark_gone(tx, &command.platform_ids)))
    })?;
    Ok(())
}

fn burst_item(connection: &Connection, asset_id: &str) -> Result<Result<QueueItem, BurstRefusal>, StorageError> {
    let row: Option<(QueueItem, bool, bool, bool)> = connection
        .query_row(
            &format!(
                "SELECT {ITEM_COLUMNS}, a.available, a.compound_kind = 'burst', a.frame_of IS NULL \
                 FROM clean_assets a WHERE a.id = ?1;"
            ),
            params![asset_id],
            |row| Ok((item_from_row(row)?, row.get(14)?, row.get(15)?, row.get(16)?)),
        )
        .optional()?;
    Ok(match row {
        None => Err(BurstRefusal::Review(ReviewRefusal::UnknownItem)),
        Some((_, false, _, _)) => Err(BurstRefusal::Review(ReviewRefusal::ItemUnavailable)),
        Some((item, true, true, true)) => Ok(item),
        Some(_) => Err(BurstRefusal::NotABurst),
    })
}

fn checked(
    connection: &Connection,
    session_id: &str,
    burst_asset_id: &str,
) -> Result<Result<QueueItem, BurstRefusal>, StorageError> {
    if let Err(refusal) = open_session(connection, session_id)? {
        return Ok(Err(BurstRefusal::Review(refusal)));
    }
    let item = match burst_item(connection, burst_asset_id)? {
        Ok(item) => item,
        Err(refusal) => return Ok(Err(refusal)),
    };
    if current_decision(connection, burst_asset_id)? == Some(DecisionValue::Remove) {
        return Ok(Err(BurstRefusal::BurstDecidedRemove));
    }
    if asset_locked(connection, burst_asset_id)? {
        return Ok(Err(BurstRefusal::Review(ReviewRefusal::ItemLocked)));
    }
    Ok(Ok(item))
}

fn open(connection: &Connection, command: &OpenBurst) -> Result<Result<BurstPicker, BurstRefusal>, StorageError> {
    if command.frames.len() > MAX_FRAMES {
        return Ok(Err(BurstRefusal::TooManyFrames));
    }
    let representative = match checked(connection, &command.session_id, &command.burst_asset_id)? {
        Ok(item) => item,
        Err(refusal) => return Ok(Err(refusal)),
    };
    let generation: i64 = connection.query_row(
        "SELECT MAX(generation, 1) FROM clean_library_sync WHERE id = 1;",
        [],
        |row| row.get(0),
    )?;
    let mut seen = BTreeSet::new();
    let mut best: Option<(f64, String)> = None;
    let mut picked = BTreeSet::new();
    for frame in &command.frames {
        if frame.platform_id.is_empty() || !seen.insert(frame.platform_id.as_str()) {
            continue;
        }
        let asset_id = if frame.platform_id == representative.platform_id {
            Some(representative.asset_id.clone())
        } else {
            upsert_frame(connection, &command.burst_asset_id, frame, generation)?
        };
        let Some(asset_id) = asset_id else { continue };
        if frame.user_picked {
            picked.insert(asset_id.clone());
        }
        let score = frame
            .preview
            .as_ref()
            .filter(|p| matches!(p.check(), PreviewCheck::Valid))
            .and_then(|p| p.grey().sharpness());
        if let Some(score) = score
            && best.as_ref().is_none_or(|(top, _)| score > *top)
        {
            best = Some((score, asset_id));
        }
    }
    let listed: Vec<&str> = seen.into_iter().collect();
    let mut statement = connection.prepare("SELECT id, platform_id FROM clean_assets WHERE frame_of = ?1;")?;
    let stored = statement
        .query_map(params![command.burst_asset_id], |row| {
            Ok((row.get::<_, String>(0)?, row.get::<_, String>(1)?))
        })?
        .collect::<Result<Vec<_>, _>>()?;
    for (id, platform_id) in stored {
        if !listed.contains(&platform_id.as_str()) {
            connection.execute("UPDATE clean_assets SET available = 0 WHERE id = ?1;", params![id])?;
        }
    }
    let best_shot = best.map(|(_, id)| id);
    let frames = frames(connection, &command.burst_asset_id)?
        .into_iter()
        .map(|(item, user_picked)| BurstFrame {
            suggest_keep: user_picked || picked.contains(&item.asset_id) || best_shot.as_ref() == Some(&item.asset_id),
            user_picked,
            item,
        })
        .collect();
    Ok(Ok(BurstPicker {
        representative,
        frames,
        best_shot,
    }))
}

fn upsert_frame(
    connection: &Connection,
    burst_asset_id: &str,
    frame: &BurstFrameInput,
    generation: i64,
) -> Result<Option<String>, StorageError> {
    let existing: Option<(String, Option<String>)> = connection
        .query_row(
            "SELECT id, frame_of FROM clean_assets WHERE platform_id = ?1;",
            params![frame.platform_id],
            |row| Ok((row.get(0)?, row.get(1)?)),
        )
        .optional()?;
    let selection = i64::from(frame.user_picked);
    match existing {
        Some((id, Some(owner))) if owner == burst_asset_id => {
            connection.execute(
                "UPDATE clean_assets SET available = 1, frame_selection = ?2, captured_at = ?3, pixel_width = ?4, \
                 pixel_height = ?5, byte_size = ?6 WHERE id = ?1;",
                params![
                    id,
                    selection,
                    frame.captured_at_ms,
                    frame.pixel_width.max(0),
                    frame.pixel_height.max(0),
                    frame.byte_size.filter(|size| *size >= 0),
                ],
            )?;
            Ok(Some(id))
        }
        Some(_) => Ok(None),
        None => {
            let id = Uuid::now_v7().to_string();
            connection.execute(
                "INSERT INTO clean_assets (id, platform_id, media_kind, compound_kind, part_count, captured_at, \
                 pixel_width, pixel_height, duration_ms, byte_size, on_device, screen_capture, burst_key, available, \
                 last_seen_generation, first_seen_at, frame_of, frame_selection) \
                 VALUES (?1, ?2, 'photo', 'single', 1, ?3, ?4, ?5, NULL, ?6, 1, 0, NULL, 1, ?7, ?8, ?9, ?10);",
                params![
                    id,
                    frame.platform_id,
                    frame.captured_at_ms,
                    frame.pixel_width.max(0),
                    frame.pixel_height.max(0),
                    frame.byte_size.filter(|size| *size >= 0),
                    generation,
                    now(),
                    burst_asset_id,
                    selection,
                ],
            )?;
            Ok(Some(id))
        }
    }
}

fn frames(connection: &Connection, burst_asset_id: &str) -> Result<Vec<(QueueItem, bool)>, StorageError> {
    let mut statement = connection.prepare(&format!(
        "SELECT {ITEM_COLUMNS}, IFNULL(a.frame_selection, 0) > 0 FROM clean_assets a \
         WHERE a.frame_of = ?1 AND a.available = 1 ORDER BY a.captured_at, a.id;"
    ))?;
    let rows = statement
        .query_map(params![burst_asset_id], |row| Ok((item_from_row(row)?, row.get(14)?)))?
        .collect::<Result<Vec<_>, _>>()?;
    Ok(rows)
}

fn resolve(
    connection: &Connection,
    command: &ResolveBurst,
) -> Result<Result<BurstResolution, BurstRefusal>, StorageError> {
    if let Err(refusal) = checked(connection, &command.session_id, &command.burst_asset_id)? {
        return Ok(Err(refusal));
    }
    let frames = frames(connection, &command.burst_asset_id)?;
    let ids: BTreeSet<&str> = frames.iter().map(|(item, _)| item.asset_id.as_str()).collect();
    if command.remove.iter().any(|id| !ids.contains(id.as_str())) {
        return Ok(Err(BurstRefusal::NotAFrame));
    }
    for id in &ids {
        if asset_locked(connection, id)? {
            return Ok(Err(BurstRefusal::Review(ReviewRefusal::ItemLocked)));
        }
    }
    let action_id = Uuid::now_v7().to_string();
    let (mut kept, mut removed) = (0_u32, 0_u32);
    for id in ids {
        let remove = command.remove.iter().any(|r| r == id);
        let value = if remove {
            removed += 1;
            DecisionValue::Remove
        } else {
            kept += 1;
            DecisionValue::Keep
        };
        insert_decision(connection, &command.session_id, id, value, Some(&action_id))?;
    }
    Ok(Ok(BurstResolution { kept, removed }))
}

fn tray_frames(connection: &Connection, session_id: &str) -> Result<Result<Vec<String>, BurstRefusal>, StorageError> {
    if let Err(refusal) = open_session(connection, session_id)? {
        return Ok(Err(BurstRefusal::Review(refusal)));
    }
    Ok(Ok(tray_items(connection, session_id)?
        .into_iter()
        .map(|item| item.asset_id)
        .filter_map(|id| {
            connection
                .query_row(
                    "SELECT platform_id FROM clean_assets WHERE id = ?1 AND frame_of IS NOT NULL;",
                    params![id],
                    |row| row.get::<_, String>(0),
                )
                .optional()
                .transpose()
        })
        .collect::<Result<Vec<_>, _>>()?))
}

fn mark_gone(connection: &Connection, platform_ids: &[String]) -> Result<Result<u32, BurstRefusal>, StorageError> {
    if platform_ids.len() > MAX_GONE {
        return Ok(Err(BurstRefusal::TooManyFrames));
    }
    let mut marked = 0_u32;
    for id in platform_ids {
        let changed = connection.execute(
            "UPDATE clean_assets SET available = 0 WHERE platform_id = ?1 AND frame_of IS NOT NULL AND available = 1;",
            params![id],
        )?;
        marked = marked.saturating_add(u32::try_from(changed).unwrap_or(0));
    }
    Ok(Ok(marked))
}
