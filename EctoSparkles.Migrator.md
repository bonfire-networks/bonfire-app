# `EctoSparkles.Migrator`
[🔗](https://github.com/bonfire-networks/ecto_sparkles/blob/main/lib/schema_migration/migrator.ex#L2)

# `create`

# `create`

# `migrate`

Run all migrations for configured repos.

Options:
  - `migration_error_callback_fn: fun` - run migrations one by one, calling `fun.(version, description, error, stacktrace)` for each that fails and carrying on. Without it, a failed migration raises and stops the run, as with Ecto. For example, to log failures and carry on:

        migrate_repo(MyApp.Repo,
          migration_error_callback_fn: fn version, desc, error, stacktrace ->
            Logger.error("Migration #{version} (#{desc}) failed: " <> Exception.format(:error, error, stacktrace))
          end
        )

Either way migrations run on connections of their own without the repo's `statement_timeout` or `idle_in_transaction_session_timeout`, since a migration that rewrites a big table can take longer than any query should (see `with_migration_repo/2`).

# `migrate_repo`

Run all migrations for the given repo.

Options: see `migrate/1`

# `migrated_versions`

# `repos`

# `rollback`

# `rollback_all`

# `rollback_to`

# `run_pending`

Runs these migrations one by one, `[{version, description, module}]`, on a pool without timeouts (`with_migration_repo/2`). A `nil` module is loaded from the migration file under `opts[:paths]`.

A failure goes to `on_error` (required) and the run carries on. Without a callback there's no need for this: `migrate_repo/2` runs Ecto's own migrator, which raises.

Returns a result per migration: `{:ok, version, description}`, `{:skipped, version, description, reason}` or `{:error, version, description, error}`.

# `status`

Print the migration status for configured Repos' migrations.

# `status`

# `with_migration_repo`

Runs `fun` with the repo pointing at a pool of its own (as its dynamic repo), whose connections have no `statement_timeout` or `idle_in_transaction_session_timeout`, then stops that pool.

A migration runs in its own process on a connection from the repo's pool (`Ecto.Migrator.up/4`), and every connection of an app's pool opens with the limits its queries should have, so a migration that outlasts them is cancelled. Code that a migration calls itself (a data migration's own queries) uses the same pool, since the migrator gives the migration's process the dynamic repo of the process that called it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
