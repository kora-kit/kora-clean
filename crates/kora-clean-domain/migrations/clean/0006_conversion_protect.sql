ALTER TABLE clean_conversions ADD COLUMN protect_new INTEGER NOT NULL DEFAULT 0 CHECK (protect_new IN (0, 1));
