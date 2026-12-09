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
        Migration {
            version: 3,
            name: "easy_wins",
            sql: include_str!("../migrations/clean/0003_easy_wins.sql"),
        },
        Migration {
            version: 4,
            name: "protect_and_queues",
            sql: include_str!("../migrations/clean/0004_protect_and_queues.sql"),
        },
        Migration {
            version: 5,
            name: "conversions_and_bursts",
            sql: include_str!("../migrations/clean/0005_conversions_and_bursts.sql"),
        },
        Migration {
            version: 6,
            name: "conversion_protect",
            sql: include_str!("../migrations/clean/0006_conversion_protect.sql"),
        },
    ],
    lock: include_str!("../migrations/clean/schema.lock"),
};
