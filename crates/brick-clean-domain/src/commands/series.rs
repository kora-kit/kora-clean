use brick_engine::StorageError;
use brick_engine::sql::{Connection, params};

use super::review::NOT_PROTECTED;
use super::scan::{PHOTO_WINDOW_MS, PREVIEW_VERSION, SCREEN_WINDOW_MS, VIDEO_DURATION_PERCENT, VIDEO_FRAMES};
use super::similarity::distance;

pub const MAX_DISTANCE: u32 = 10;
pub const MAX_SERIES: usize = 50;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(crate) enum SeriesKind {
    Photo,
    Screen,
    Video,
}

impl SeriesKind {
    fn filter(self) -> &'static str {
        match self {
            Self::Photo => "a.media_kind = 'photo' AND a.screen_capture = 0",
            Self::Screen => "a.media_kind = 'photo' AND a.screen_capture = 1",
            Self::Video => "a.media_kind = 'video' AND a.duration_ms > 0",
        }
    }

    fn fingerprint_len(self) -> usize {
        match self {
            Self::Photo | Self::Screen => 8,
            Self::Video => 8 * VIDEO_FRAMES.len(),
        }
    }
}

struct Candidate {
    id: String,
    captured: i64,
    duration: i64,
    gradient: Vec<u8>,
}

fn candidates(connection: &Connection, kind: SeriesKind) -> Result<Vec<Candidate>, StorageError> {
    let order = if kind == SeriesKind::Video {
        "a.duration_ms, a.captured_at, a.id"
    } else {
        "a.captured_at, a.id"
    };
    let mut statement = connection.prepare(&format!(
        "SELECT a.id, a.captured_at, IFNULL(a.duration_ms, 0), f.value FROM clean_assets a \
         JOIN clean_fingerprints f ON f.asset_id = a.id AND f.kind = 'gradient' AND f.version = ?1 \
         AND f.state = 'done' AND f.source_captured_at = a.captured_at AND f.source_size IS a.byte_size \
         WHERE a.available = 1 AND a.frame_of IS NULL AND a.on_device = 1 AND {} AND {NOT_PROTECTED} ORDER BY {order};",
        kind.filter()
    ))?;
    let rows = statement
        .query_map(params![PREVIEW_VERSION], |row| {
            Ok(Candidate {
                id: row.get(0)?,
                captured: row.get(1)?,
                duration: row.get(2)?,
                gradient: row.get(3)?,
            })
        })?
        .collect::<Result<Vec<_>, _>>()?;
    let len = kind.fingerprint_len();
    Ok(rows.into_iter().filter(|c| c.gradient.len() == len).collect())
}

fn alike(a: &Candidate, b: &Candidate) -> bool {
    a.gradient
        .chunks(8)
        .zip(b.gradient.chunks(8))
        .all(|(x, y)| distance(x, y) <= MAX_DISTANCE)
}

struct Components {
    parent: Vec<usize>,
}

impl Components {
    fn new(len: usize) -> Self {
        Self {
            parent: (0..len).collect(),
        }
    }

    fn root(&mut self, mut index: usize) -> usize {
        while let Some(&parent) = self.parent.get(index) {
            if parent == index {
                break;
            }
            let grand = self.parent.get(parent).copied().unwrap_or(parent);
            if let Some(slot) = self.parent.get_mut(index) {
                *slot = grand;
            }
            index = parent;
        }
        index
    }

    fn join(&mut self, a: usize, b: usize) {
        let (ra, rb) = (self.root(a), self.root(b));
        if ra != rb
            && let Some(slot) = self.parent.get_mut(ra.max(rb))
        {
            *slot = ra.min(rb);
        }
    }
}

fn joined(items: &[Candidate], kind: SeriesKind) -> Components {
    let mut components = Components::new(items.len());
    for (i, a) in items.iter().enumerate() {
        for (offset, b) in items.iter().skip(i + 1).enumerate() {
            let within = match kind {
                SeriesKind::Photo => b.captured - a.captured <= PHOTO_WINDOW_MS,
                SeriesKind::Screen => b.captured - a.captured <= SCREEN_WINDOW_MS,
                SeriesKind::Video => (b.duration - a.duration) * 100 <= VIDEO_DURATION_PERCENT * b.duration,
            };
            if !within {
                break;
            }
            if alike(a, b) {
                components.join(i, i + 1 + offset);
            }
        }
    }
    components
}

fn split(mut members: Vec<(i64, String)>, out: &mut Vec<Vec<String>>) {
    if members.len() < 2 {
        return;
    }
    if members.len() <= MAX_SERIES {
        out.push(members.into_iter().map(|(_, id)| id).collect());
        return;
    }
    let cut = members
        .windows(2)
        .enumerate()
        .max_by(|(i, a), (j, b)| {
            let gap_a = a.get(1).map_or(0, |x| x.0) - a.first().map_or(0, |x| x.0);
            let gap_b = b.get(1).map_or(0, |x| x.0) - b.first().map_or(0, |x| x.0);
            gap_a.cmp(&gap_b).then(j.cmp(i))
        })
        .map_or(MAX_SERIES - 1, |(i, _)| i);
    let rest = members.split_off(cut + 1);
    split(members, out);
    split(rest, out);
}

pub(crate) fn series(connection: &Connection, kind: SeriesKind) -> Result<Vec<Vec<String>>, StorageError> {
    let items = candidates(connection, kind)?;
    let mut components = joined(&items, kind);
    let mut grouped: std::collections::BTreeMap<usize, Vec<(i64, String)>> = std::collections::BTreeMap::new();
    for (index, item) in items.iter().enumerate() {
        grouped
            .entry(components.root(index))
            .or_default()
            .push((item.captured, item.id.clone()));
    }
    let mut out = Vec::new();
    for mut members in grouped.into_values() {
        members.sort();
        split(members, &mut out);
    }
    Ok(out)
}
