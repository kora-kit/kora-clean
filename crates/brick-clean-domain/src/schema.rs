use brick_engine::{Migration, SchemaSet};

pub const CLEAN_SCHEMA: SchemaSet = SchemaSet {
    namespace: "clean",
    migrations: &[Migration {
        version: 1,
        name: "library",
        sql: include_str!("../migrations/clean/0001_library.sql"),
    }],
    lock: include_str!("../migrations/clean/schema.lock"),
};
