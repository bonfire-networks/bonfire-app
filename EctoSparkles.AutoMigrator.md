# `EctoSparkles.AutoMigrator`
[🔗](https://github.com/bonfire-networks/ecto_sparkles/blob/main/lib/schema_migration/auto_migrator.ex#L1)

Runs ecto migrations automatically on startup (add this to your app's supervision tree)

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `init`

# `start_link`

# `startup_migrations`

Runs each repo's pending migrations. A failed migration stops boot, as with Ecto, unless `opts[:migration_error_callback_fn]` names a function to report it to and carry on (see `EctoSparkles.Migrator.migrate/1`), for example from the supervision tree: `{EctoSparkles.AutoMigrator, migration_error_callback_fn: &MyApp.report_migration_error/4}`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
