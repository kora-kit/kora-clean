CREATE TABLE clean_scans (
    id TEXT PRIMARY KEY NOT NULL,
    kinds TEXT NOT NULL,
    state TEXT NOT NULL CHECK (state IN ('running', 'cancelled', 'finished')),
    started_at INTEGER NOT NULL,
    ended_at INTEGER,
    finished_count INTEGER NOT NULL CHECK (finished_count >= 0),
    total_count INTEGER NOT NULL CHECK (total_count >= 0)
) STRICT;

CREATE UNIQUE INDEX clean_scans_one_running ON clean_scans (state) WHERE state = 'running';

CREATE TABLE clean_fingerprints (
    asset_id TEXT NOT NULL REFERENCES clean_assets (id),
    kind TEXT NOT NULL CHECK (kind IN ('content_hash', 'gradient', 'sharpness')),
    version INTEGER NOT NULL CHECK (version >= 1),
    state TEXT NOT NULL CHECK (state IN ('done', 'undecodable', 'skipped')),
    value BLOB,
    score REAL,
    source_size INTEGER,
    source_captured_at INTEGER NOT NULL,
    computed_at INTEGER NOT NULL,
    CHECK ((state = 'done') = (value IS NOT NULL OR score IS NOT NULL)),
    PRIMARY KEY (asset_id, kind, version)
) STRICT;

CREATE INDEX clean_fingerprints_by_value ON clean_fingerprints (kind, version, value) WHERE state = 'done';

CREATE TABLE clean_byte_checks (
    asset_id TEXT NOT NULL REFERENCES clean_assets (id),
    reference_id TEXT NOT NULL REFERENCES clean_assets (id),
    hash_version INTEGER NOT NULL CHECK (hash_version >= 1),
    hash BLOB NOT NULL,
    result TEXT NOT NULL CHECK (result IN ('equal', 'different', 'unreadable')),
    checked_at INTEGER NOT NULL,
    PRIMARY KEY (asset_id, reference_id, hash_version)
) STRICT;

CREATE TABLE clean_groups (
    id TEXT PRIMARY KEY NOT NULL,
    list_kind TEXT NOT NULL CHECK (list_kind IN ('identical', 'look_alike')),
    signature TEXT NOT NULL,
    state TEXT NOT NULL CHECK (state IN ('open', 'resolved', 'dismissed')),
    created_at INTEGER NOT NULL,
    updated_at INTEGER NOT NULL,
    UNIQUE (list_kind, signature)
) STRICT;

CREATE TABLE clean_group_members (
    group_id TEXT NOT NULL REFERENCES clean_groups (id),
    asset_id TEXT NOT NULL REFERENCES clean_assets (id),
    suggested TEXT NOT NULL CHECK (suggested IN ('keep', 'remove')),
    rank INTEGER NOT NULL CHECK (rank >= 0),
    PRIMARY KEY (group_id, asset_id)
) STRICT;

CREATE INDEX clean_group_members_by_asset ON clean_group_members (asset_id);
