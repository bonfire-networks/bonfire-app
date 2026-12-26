# `Bonfire.Common.Repo.MissingTables`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/repo/missing_tables.ex#L1)

Finds the schemas whose table is missing from the database, for example because the migrations of an extension failed at boot (boot logs a failed migration and carries on).

# `child_spec`

Supervision tree entry that runs `run/0` to completion when it starts, then ignores itself (so no process stays). Because a supervisor starts its children in order, placing it right after the migrator means the check sees the migrated database, and finishes before the children after it start.

Limitations: only a failure of the check's own query is logged, with boot carrying on and nothing disabled; a missing table is reported with `err` as in `run/2`, so it raises in test env and is not swallowed here. With automatic migrations turned off, it checks whatever state the database is in at that point.

# `missing`

```elixir
@spec missing([module()]) :: [module()]
```

Returns the schemas, out of the given ones (by default every schema `Bonfire.Common.SchemaModule.modules_all/0` knows about), whose table does not exist in the database.

Runs one query for all the tables, using `to_regclass` on each schema's source.

Limitations: only tables are checked, not columns, so a missing column still fails its queries. Schemas with no table of their own (embedded or virtual ones) are ignored. If the query itself fails (eg. no database connection), an error is logged and no schema is reported as missing.

# `missing_schemas`

```elixir
@spec missing_schemas() :: [module()]
```

The schemas whose table was found missing by `run/1` (empty if none, or if it has not run).

Read by `Bonfire.Common.Repo.Preload` to skip assocs to those schemas.

# `modules_to_disable`

```elixir
@spec modules_to_disable([module()]) :: [module()]
```

Returns the given schemas plus the context and query modules linked to them, in both directions: the ones a schema names with `context_module/0` and `query_module/0`, and the ones that name the schema with `schema_module/0`.

Pure: nothing is disabled. Limitations: only modules that declare the `ContextModule`, `QueryModule` or `SchemaModule` behaviours are linked, so a module that reaches a schema in any other way (an alias, a join in a query of another module) is not returned and needs its own `Bonfire.Common.Extend.module_enabled?/2` check.

# `record_missing`

```elixir
@spec record_missing([module()]) :: :ok
```

Records which schemas are missing their table, for `missing_schemas/0`. `run/1` calls this; pass `[]` to clear it.

Limitation: it only records, it does not disable anything (use `run/1` for that).

# `run`

```elixir
@spec run([module()], keyword()) :: :ok
```

Disables, for this run of the instance, every schema (default: all the known ones) whose table is missing, with the modules `modules_to_disable/1` finds for it.

A module is disabled by putting `:disabled` as its `:modularity` in `Bonfire.Common.Config`, which `Bonfire.Common.Extend.module_enabled?/2` reads. This is never saved to Settings, so once the table exists a restart enables the module again. Every missing schema is disabled and recorded first, then all of them are reported together, in one message naming each missing table and the modules disabled for it. The report uses Untangle's `err` (an error log in prod, a visible warning in dev, and a raise in test env, so a table missing from the test database fails the run). Pass `skip_err: true` to only warn, for a test that leaves a table missing on purpose. Because the disabling and recording come first, a raise from `err` leaves them in place. The missing schemas are recorded for `missing_schemas/0`.

Schemas whose module or extension is already disabled by config (`Bonfire.Common.Extend.module_enabled?/2` is false) are not checked, not recorded and not reported: they are off on purpose. Schemas listed in `config :bonfire_common, Bonfire.Common.Repo.MissingTables, expected_missing: [...]` are still disabled and recorded when their table is missing, but are reported with `info` instead (even without `skip_err`), for a schema that stays enabled where its table exists.

An extension that is of no use without some schema names it in `config :bonfire_common, Bonfire.Common.Repo.MissingTables, required_schemas: [my_extension: [MyExtension.Schema]]`. When that schema's table is missing, the whole extension is disabled too, so its pages, components and filters that only check their own module or the extension are off as well.

Limitations: a process that has already looked up a disabled module keeps its cached answer; direct calls that do not check `module_enabled?/2` still run; a module disabled here stays disabled until restart, even if the table is created meanwhile; and `expected_missing` has no effect on schemas that are not missing.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
