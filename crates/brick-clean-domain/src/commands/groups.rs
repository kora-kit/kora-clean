use std::collections::{BTreeMap, BTreeSet};

use brick_engine::sql::{Connection, OptionalExtension, params};
use brick_engine::{Command, CommandBus, CommandError, SharedStore, StorageError};
use sha2::{Digest, Sha256};
use uuid::Uuid;

use super::now;
use super::review::{
    DecisionValue, ITEM_COLUMNS, NOT_PROTECTED, QueueItem, QueueKind, asset_locked, current_decision, insert_decision,
    item_from_row, list_session,
};
use super::scan::{CONTENT_HASH_VERSION, ScanKind, hashed_copies, scan_ever_ran, unscanned_count};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[non_exhaustive]
pub enum GroupListKind {
    Identical,
}

impl GroupListKind {
    fn as_sql(self) -> &'static str {
        match self {
            Self::Identical => "identical",
        }
    }
}

#[derive(Debug, Clone, PartialEq)]
pub struct GroupMember {
    pub item: QueueItem,
    pub suggested: DecisionValue,
    pub current: Option<DecisionValue>,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Group {
    pub group_id: String,
    pub members: Vec<GroupMember>,
    pub reclaimable_bytes: i64,
}

#[derive(Debug, Clone, PartialEq)]
pub struct GroupList {
    pub groups: Vec<Group>,
    pub not_scanned: u32,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct GroupResolution {
    pub session_id: String,
    pub kept: u32,
    pub removed: u32,
}

#[derive(Debug, Clone, PartialEq, Eq)]
#[non_exhaustive]
pub enum GroupRefusal {
    ScanNotRun,
    UnknownGroup,
    GroupClosed,
    NoKeeper,
    NotAMember,
    ItemLocked,
}

pub struct ListGroups {
    pub kind: GroupListKind,
}

impl Command for ListGroups {
    const NAME: &'static str = "clean.group.list";
    type Output = Result<GroupList, GroupRefusal>;
}

pub struct ResolveGroup {
    pub group_id: String,
    pub keep: Vec<String>,
}

impl Command for ResolveGroup {
    const NAME: &'static str = "clean.group.resolve";
    type Output = Result<GroupResolution, GroupRefusal>;
}

pub struct DismissGroup {
    pub group_id: String,
}

impl Command for DismissGroup {
    const NAME: &'static str = "clean.group.dismiss";
    type Output = Result<(), GroupRefusal>;
}

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let s = store.clone();
    bus.register(move |command: ListGroups| {
        s.command::<ListGroups, _>(|store| store.transaction(|tx| list(tx, command.kind)))
    })?;
    let s = store.clone();
    bus.register(move |command: ResolveGroup| {
        s.command::<ResolveGroup, _>(|store| store.transaction(|tx| resolve(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |command: DismissGroup| {
        s.command::<DismissGroup, _>(|store| store.transaction(|tx| dismiss(tx, &command.group_id)))
    })?;
    Ok(())
}

fn identical_sets(connection: &Connection) -> Result<Vec<Vec<String>>, StorageError> {
    let mut sets: BTreeMap<String, BTreeSet<String>> = BTreeMap::new();
    for (asset, reference, hash) in hashed_copies(connection)? {
        let equal: bool = connection
            .query_row(
                "SELECT result = 'equal' FROM clean_byte_checks WHERE asset_id = ?1 AND reference_id = ?2 \
                 AND hash_version = ?3 AND hash = ?4;",
                params![asset, reference, CONTENT_HASH_VERSION, hash],
                |row| row.get(0),
            )
            .optional()?
            .unwrap_or(false);
        if equal {
            let set = sets.entry(reference.clone()).or_default();
            set.insert(reference);
            set.insert(asset);
        }
    }
    let mut protected = connection.prepare("SELECT EXISTS (SELECT 1 FROM clean_protect_marks WHERE asset_id = ?1);")?;
    let mut kept = Vec::with_capacity(sets.len());
    for set in sets.into_values() {
        let mut members = Vec::with_capacity(set.len());
        for member in set {
            if !protected.query_row(params![member], |row| row.get::<_, bool>(0))? {
                members.push(member);
            }
        }
        if members.len() > 1 {
            kept.push(members);
        }
    }
    Ok(kept)
}

fn signature(members: &[String]) -> String {
    let mut hasher = Sha256::new();
    for member in members {
        hasher.update(member.as_bytes());
        hasher.update([0]);
    }
    hasher.finalize().iter().map(|byte| format!("{byte:02x}")).collect()
}

fn sync_groups(connection: &Connection, kind: GroupListKind, sets: &[Vec<String>]) -> Result<(), StorageError> {
    let signatures: Vec<String> = sets.iter().map(|set| signature(set)).collect();
    let mut statement =
        connection.prepare("SELECT id, signature FROM clean_groups WHERE list_kind = ?1 AND state = 'open';")?;
    let open = statement
        .query_map(params![kind.as_sql()], |row| {
            Ok((row.get::<_, String>(0)?, row.get::<_, String>(1)?))
        })?
        .collect::<Result<Vec<_>, _>>()?;
    for (group_id, stale) in open {
        if !signatures.contains(&stale) {
            connection.execute(
                "DELETE FROM clean_group_members WHERE group_id = ?1;",
                params![group_id],
            )?;
            connection.execute("DELETE FROM clean_groups WHERE id = ?1;", params![group_id])?;
        }
    }
    let created = now();
    for (set, signature) in sets.iter().zip(&signatures) {
        let group_id = Uuid::now_v7().to_string();
        let inserted = connection.execute(
            "INSERT INTO clean_groups (id, list_kind, signature, state, created_at, updated_at) \
             VALUES (?1, ?2, ?3, 'open', ?4, ?4) ON CONFLICT (list_kind, signature) DO NOTHING;",
            params![group_id, kind.as_sql(), signature, created],
        )?;
        if inserted == 1 {
            for (rank, member) in set.iter().enumerate() {
                connection.execute(
                    "INSERT INTO clean_group_members (group_id, asset_id, suggested, rank) VALUES (?1, ?2, 'remove', ?3);",
                    params![group_id, member, i64::try_from(rank).unwrap_or(i64::MAX)],
                )?;
            }
        }
    }
    Ok(())
}

fn members(connection: &Connection, group_id: &str) -> Result<Vec<QueueItem>, StorageError> {
    let mut statement = connection.prepare(&format!(
        "SELECT {ITEM_COLUMNS} FROM clean_group_members m JOIN clean_assets a ON a.id = m.asset_id \
         WHERE m.group_id = ?1 AND a.available = 1 AND {NOT_PROTECTED} ORDER BY a.captured_at, a.first_seen_at, a.id;"
    ))?;
    let items = statement
        .query_map(params![group_id], item_from_row)?
        .collect::<Result<Vec<_>, _>>()?;
    Ok(items)
}

fn suggest(items: Vec<(QueueItem, Option<DecisionValue>)>) -> Vec<GroupMember> {
    let held =
        |item: &QueueItem, current: Option<DecisionValue>| item.favourite || current == Some(DecisionValue::Keep);
    let decided_keep = items.iter().any(|(item, current)| held(item, *current));
    let keeper = if decided_keep {
        None
    } else {
        items
            .iter()
            .position(|(_, current)| *current != Some(DecisionValue::Remove))
            .or(Some(0))
    };
    items
        .into_iter()
        .enumerate()
        .map(|(index, (item, current))| {
            let keep = held(&item, current) || keeper == Some(index);
            GroupMember {
                item,
                suggested: if keep {
                    DecisionValue::Keep
                } else {
                    DecisionValue::Remove
                },
                current,
            }
        })
        .collect()
}

fn group(connection: &Connection, group_id: String) -> Result<Option<Group>, StorageError> {
    let items = members(connection, &group_id)?;
    if items.len() < 2 || items.iter().all(|item| item.favourite) {
        return Ok(None);
    }
    let mut decided = Vec::with_capacity(items.len());
    for item in items {
        let current = current_decision(connection, &item.asset_id)?;
        decided.push((item, current));
    }
    let members = suggest(decided);
    for (rank, member) in members.iter().enumerate() {
        connection.execute(
            "UPDATE clean_group_members SET suggested = ?3, rank = ?4 WHERE group_id = ?1 AND asset_id = ?2;",
            params![
                group_id,
                member.item.asset_id,
                if member.suggested == DecisionValue::Keep {
                    "keep"
                } else {
                    "remove"
                },
                i64::try_from(rank).unwrap_or(i64::MAX)
            ],
        )?;
    }
    let reclaimable_bytes = members
        .iter()
        .filter(|member| member.suggested == DecisionValue::Remove)
        .filter_map(|member| member.item.byte_size)
        .sum();
    Ok(Some(Group {
        group_id,
        members,
        reclaimable_bytes,
    }))
}

fn list(connection: &Connection, kind: GroupListKind) -> Result<Result<GroupList, GroupRefusal>, StorageError> {
    if !scan_ever_ran(connection, ScanKind::Identical)? {
        return Ok(Err(GroupRefusal::ScanNotRun));
    }
    let sets = identical_sets(connection)?;
    sync_groups(connection, kind, &sets)?;
    let mut statement = connection.prepare(
        "SELECT g.id FROM clean_groups g WHERE g.list_kind = ?1 AND g.state = 'open' \
         ORDER BY (SELECT MIN(a.captured_at) FROM clean_group_members m JOIN clean_assets a ON a.id = m.asset_id \
         WHERE m.group_id = g.id) DESC, g.id;",
    )?;
    let ids = statement
        .query_map(params![kind.as_sql()], |row| row.get::<_, String>(0))?
        .collect::<Result<Vec<_>, _>>()?;
    let mut groups = Vec::new();
    for group_id in ids {
        if let Some(group) = group(connection, group_id)? {
            groups.push(group);
        }
    }
    Ok(Ok(GroupList {
        groups,
        not_scanned: unscanned_count(connection)?,
    }))
}

fn open_group(connection: &Connection, group_id: &str) -> Result<Result<Group, GroupRefusal>, StorageError> {
    let state: Option<String> = connection
        .query_row(
            "SELECT state FROM clean_groups WHERE id = ?1;",
            params![group_id],
            |row| row.get(0),
        )
        .optional()?;
    match state.as_deref() {
        None => Ok(Err(GroupRefusal::UnknownGroup)),
        Some("open") => Ok(group(connection, group_id.to_owned())?.ok_or(GroupRefusal::GroupClosed)),
        Some(_) => Ok(Err(GroupRefusal::GroupClosed)),
    }
}

fn close_group(connection: &Connection, group_id: &str, state: &str) -> Result<(), StorageError> {
    connection.execute(
        "UPDATE clean_groups SET state = ?2, updated_at = ?3 WHERE id = ?1;",
        params![group_id, state, now()],
    )?;
    Ok(())
}

fn resolve(
    connection: &Connection,
    command: &ResolveGroup,
) -> Result<Result<GroupResolution, GroupRefusal>, StorageError> {
    let group = match open_group(connection, &command.group_id)? {
        Ok(group) => group,
        Err(refusal) => return Ok(Err(refusal)),
    };
    let member_ids: BTreeSet<&str> = group.members.iter().map(|m| m.item.asset_id.as_str()).collect();
    if command.keep.iter().any(|id| !member_ids.contains(id.as_str())) {
        return Ok(Err(GroupRefusal::NotAMember));
    }
    if command.keep.is_empty() {
        return Ok(Err(GroupRefusal::NoKeeper));
    }
    for id in &member_ids {
        if asset_locked(connection, id)? {
            return Ok(Err(GroupRefusal::ItemLocked));
        }
    }
    let session_id = list_session(connection, &QueueKind::Identical)?;
    let (mut kept, mut removed) = (0, 0);
    for id in member_ids {
        let keep = command.keep.iter().any(|k| k == id);
        let value = if keep {
            DecisionValue::Keep
        } else {
            DecisionValue::Remove
        };
        insert_decision(connection, &session_id, id, value, None)?;
        if keep {
            kept += 1;
        } else {
            removed += 1;
        }
    }
    close_group(connection, &command.group_id, "resolved")?;
    Ok(Ok(GroupResolution {
        session_id,
        kept,
        removed,
    }))
}

fn dismiss(connection: &Connection, group_id: &str) -> Result<Result<(), GroupRefusal>, StorageError> {
    Ok(match open_group(connection, group_id)? {
        Ok(_) => {
            close_group(connection, group_id, "dismissed")?;
            Ok(())
        }
        Err(refusal) => Err(refusal),
    })
}
