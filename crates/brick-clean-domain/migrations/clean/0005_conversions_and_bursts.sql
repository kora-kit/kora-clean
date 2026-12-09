CREATE TABLE clean_conversions (
    id TEXT PRIMARY KEY NOT NULL,
    session_id TEXT NOT NULL REFERENCES clean_sessions (id),
    asset_id TEXT NOT NULL REFERENCES clean_assets (id),
    kind TEXT NOT NULL CHECK (kind IN ('video_compression', 'paired_still')),
    original_size INTEGER CHECK (original_size IS NULL OR original_size >= 0),
    estimated_size INTEGER CHECK (estimated_size IS NULL OR estimated_size >= 0),
    state TEXT NOT NULL CHECK (state IN ('planned', 'written', 'failed')),
    new_platform_id TEXT,
    new_size INTEGER CHECK (new_size IS NULL OR new_size >= 0),
    failure TEXT,
    created_at INTEGER NOT NULL,
    recorded_at INTEGER,
    CHECK ((state = 'written') = (new_size IS NOT NULL))
) STRICT;

CREATE INDEX clean_conversions_by_asset ON clean_conversions (asset_id, state);

ALTER TABLE clean_assets ADD COLUMN frame_of TEXT REFERENCES clean_assets (id);
ALTER TABLE clean_assets ADD COLUMN frame_selection INTEGER CHECK (frame_selection IS NULL OR frame_selection >= 0);

CREATE INDEX clean_assets_by_burst ON clean_assets (frame_of) WHERE frame_of IS NOT NULL;
