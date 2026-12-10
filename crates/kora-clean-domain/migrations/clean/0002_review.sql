CREATE TABLE clean_sessions (
    id TEXT PRIMARY KEY NOT NULL,
    queue_kind TEXT NOT NULL CHECK (queue_kind IN ('newest', 'oldest', 'largest', 'month', 'list')),
    queue_arg TEXT NOT NULL,
    media_filter TEXT NOT NULL CHECK (media_filter IN ('all', 'photos', 'videos')),
    created_at INTEGER NOT NULL,
    last_active_at INTEGER NOT NULL,
    position INTEGER NOT NULL CHECK (position >= 0),
    state TEXT NOT NULL CHECK (state IN ('open', 'closed'))
) STRICT;

CREATE UNIQUE INDEX clean_sessions_one_open_per_queue
    ON clean_sessions (queue_kind, queue_arg, media_filter) WHERE state = 'open';

CREATE TABLE clean_decisions (
    session_id TEXT NOT NULL REFERENCES clean_sessions (id),
    sequence INTEGER NOT NULL CHECK (sequence >= 1),
    asset_id TEXT NOT NULL REFERENCES clean_assets (id),
    value TEXT NOT NULL CHECK (value IN ('keep', 'remove', 'skip', 'undecided')),
    recorded_at INTEGER NOT NULL,
    superseded INTEGER NOT NULL CHECK (superseded IN (0, 1)),
    PRIMARY KEY (session_id, sequence)
) STRICT;

CREATE INDEX clean_decisions_by_asset ON clean_decisions (session_id, asset_id, sequence);
CREATE INDEX clean_decisions_by_asset_only ON clean_decisions (asset_id);

CREATE TABLE clean_batches (
    id TEXT PRIMARY KEY NOT NULL,
    session_id TEXT NOT NULL REFERENCES clean_sessions (id),
    created_at INTEGER NOT NULL,
    sequence_cutoff INTEGER NOT NULL CHECK (sequence_cutoff >= 0),
    state TEXT NOT NULL CHECK (state IN ('pending', 'settled')),
    outcome TEXT CHECK (outcome IS NULL OR outcome IN ('all_removed', 'some_removed', 'cancelled', 'failed')),
    settled_at INTEGER,
    CHECK ((state = 'pending') = (outcome IS NULL))
) STRICT;

CREATE UNIQUE INDEX clean_batches_one_pending_per_session ON clean_batches (session_id) WHERE state = 'pending';

CREATE TABLE clean_batch_items (
    batch_id TEXT NOT NULL REFERENCES clean_batches (id),
    asset_id TEXT NOT NULL REFERENCES clean_assets (id),
    ordinal INTEGER NOT NULL CHECK (ordinal >= 0),
    size_at_preparation INTEGER CHECK (size_at_preparation IS NULL OR size_at_preparation >= 0),
    result TEXT CHECK (result IS NULL OR result IN ('removed', 'still_present', 'dropped_unavailable')),
    PRIMARY KEY (batch_id, asset_id)
) STRICT;

CREATE INDEX clean_batch_items_by_asset ON clean_batch_items (asset_id);
