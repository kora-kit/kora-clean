use brick_engine::{Migration, SchemaSet};

pub const CLEAN_SCHEMA: SchemaSet = SchemaSet {
    namespace: "clean",
    migrations: &[
        Migration {
            version: 1,
            name: "library",
            sql: include_str!("../migrations/clean/0001_library.sql"),
        },
        Migration {
            version: 2,
            name: "review",
            sql: include_str!("../migrations/clean/0002_review.sql"),
        },
    ],
    lock: include_str!("../migrations/clean/schema.lock"),
};
