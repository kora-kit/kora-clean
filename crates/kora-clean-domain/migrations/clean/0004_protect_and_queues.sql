ALTER TABLE clean_assets ADD COLUMN favourite INTEGER NOT NULL DEFAULT 0 CHECK (favourite IN (0, 1));

CREATE TABLE clean_protect_marks (
    asset_id TEXT PRIMARY KEY NOT NULL REFERENCES clean_assets (id),
    created_at INTEGER NOT NULL
) STRICT;

CREATE TABLE clean_album_members (
    session_id TEXT NOT NULL REFERENCES clean_sessions (id),
    asset_id TEXT NOT NULL REFERENCES clean_assets (id),
    ordinal INTEGER NOT NULL CHECK (ordinal >= 0),
    PRIMARY KEY (session_id, asset_id)
) STRICT;

ALTER TABLE clean_decisions ADD COLUMN action_id TEXT;

CREATE INDEX clean_decisions_by_action ON clean_decisions (session_id, action_id) WHERE action_id IS NOT NULL;

ALTER TABLE clean_batches ADD COLUMN requested_size INTEGER CHECK (requested_size IS NULL OR requested_size >= 1);
