CREATE TABLE clean_assets (
    id TEXT PRIMARY KEY NOT NULL,
    platform_id TEXT NOT NULL UNIQUE,
    media_kind TEXT NOT NULL CHECK (media_kind IN ('photo', 'video')),
    compound_kind TEXT NOT NULL CHECK (compound_kind IN ('single', 'live_pair', 'burst', 'raw_pair', 'motion_photo')),
    part_count INTEGER NOT NULL CHECK (part_count >= 1),
    captured_at INTEGER NOT NULL,
    pixel_width INTEGER NOT NULL CHECK (pixel_width >= 0),
    pixel_height INTEGER NOT NULL CHECK (pixel_height >= 0),
    duration_ms INTEGER CHECK (duration_ms IS NULL OR duration_ms >= 0),
    byte_size INTEGER CHECK (byte_size IS NULL OR byte_size >= 0),
    on_device INTEGER NOT NULL CHECK (on_device IN (0, 1)),
    screen_capture INTEGER NOT NULL CHECK (screen_capture IN (0, 1)),
    burst_key TEXT,
    available INTEGER NOT NULL CHECK (available IN (0, 1)),
    last_seen_generation INTEGER NOT NULL CHECK (last_seen_generation >= 1),
    first_seen_at INTEGER NOT NULL
) STRICT;

CREATE INDEX clean_assets_by_capture ON clean_assets (available, captured_at);
CREATE INDEX clean_assets_by_size ON clean_assets (available, byte_size);
CREATE INDEX clean_assets_by_generation ON clean_assets (available, last_seen_generation);

CREATE TABLE clean_library_sync (
    id INTEGER PRIMARY KEY NOT NULL CHECK (id = 1),
    generation INTEGER NOT NULL CHECK (generation >= 0),
    completed INTEGER NOT NULL CHECK (completed IN (0, 1))
) STRICT;

INSERT INTO clean_library_sync (id, generation, completed) VALUES (1, 0, 1);
