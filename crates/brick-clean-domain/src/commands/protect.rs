use brick_engine::sql::{Connection, OptionalExtension, params};
use brick_engine::{Command, CommandBus, CommandError, SharedStore, StorageError};
use std::collections::HashSet;

use super::review::{MAX_BULK_ITEMS, asset_locked};
use super::{count, now};

pub struct SetProtected {
    pub asset_ids: Vec<String>,
    pub protected: bool,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ProtectOutcome {
    pub changed: u32,
    pub left_tray: u32,
}

#[derive(Debug, Clone, PartialEq, Eq)]
#[non_exhaustive]
pub enum ProtectRefusal {
    UnknownItems(u32),
    ItemsLocked(u32),
    TooManyItems,
}

impl Command for SetProtected {
    const NAME: &'static str = "clean.protect.set";
    type Output = Result<ProtectOutcome, ProtectRefusal>;
}

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let s = store.clone();
    bus.register(move |command: SetProtected| {
        s.command::<SetProtected, _>(|store| store.transaction(|tx| set_protected(tx, &command)))
    })?;
    Ok(())
}

fn set_protected(
    connection: &Connection,
    command: &SetProtected,
) -> Result<Result<ProtectOutcome, ProtectRefusal>, StorageError> {
    let mut seen = HashSet::new();
    let ids: Vec<&String> = command.asset_ids.iter().filter(|id| seen.insert(id.as_str())).collect();
    if ids.len() > MAX_BULK_ITEMS {
        return Ok(Err(ProtectRefusal::TooManyItems));
    }
    let mut unknown = 0_u32;
    let mut locked = 0_u32;
    for id in &ids {
        let known = connection
            .query_row("SELECT 1 FROM clean_assets WHERE id = ?1;", params![id], |_| Ok(()))
            .optional()?
            .is_some();
        if !known {
            unknown += 1;
        } else if command.protected && asset_locked(connection, id)? {
            locked += 1;
        }
    }
    if unknown > 0 {
        return Ok(Err(ProtectRefusal::UnknownItems(unknown)));
    }
    if locked > 0 {
        return Ok(Err(ProtectRefusal::ItemsLocked(locked)));
    }
    let mut changed = 0_i64;
    let mut left_tray = 0_i64;
    for id in ids {
        if command.protected {
            let inserted = connection.execute(
                "INSERT OR IGNORE INTO clean_protect_marks (asset_id, created_at) VALUES (?1, ?2);",
                params![id, now()],
            )?;
            changed += i64::try_from(inserted).unwrap_or(0);
            left_tray += leave_tray(connection, id)?;
        } else {
            let removed = connection.execute("DELETE FROM clean_protect_marks WHERE asset_id = ?1;", params![id])?;
            changed += i64::try_from(removed).unwrap_or(0);
        }
    }
    Ok(Ok(ProtectOutcome {
        changed: count(changed),
        left_tray: count(left_tray),
    }))
}

fn leave_tray(connection: &Connection, asset_id: &str) -> Result<i64, StorageError> {
    let mut statement = connection.prepare(
        "SELECT d.session_id, d.value FROM clean_decisions d JOIN clean_sessions s ON s.id = d.session_id \
         WHERE s.state = 'open' AND d.asset_id = ?1 AND d.superseded = 0 \
         AND d.sequence = (SELECT MAX(e.sequence) FROM clean_decisions e WHERE e.session_id = d.session_id \
         AND e.asset_id = d.asset_id AND e.superseded = 0);",
    )?;
    let current = statement
        .query_map(params![asset_id], |row| {
            Ok((row.get::<_, String>(0)?, row.get::<_, String>(1)?))
        })?
        .collect::<Result<Vec<_>, _>>()?;
    let mut left = 0;
    for (session_id, value) in current {
        if value == "remove" {
            connection.execute(
                "UPDATE clean_decisions SET superseded = 1 WHERE session_id = ?1 AND asset_id = ?2;",
                params![session_id, asset_id],
            )?;
            left += 1;
        }
    }
    Ok(left)
}
