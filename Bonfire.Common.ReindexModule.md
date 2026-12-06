# `Bonfire.Common.ReindexModule`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/extension_behaviours/reindex_module.ex#L2)

A global registry of modules that can (re)index a type of object into the search index
(e.g. users, posts), used to backfill the index after enabling search or switching adapters.

Each implementing module is *also* an `EctoSparkles.DataMigration` (defining `config`, `base_query`
and `migrate`), so it (re)indexes its objects in throttled, keyset-paginated batches.
`Bonfire.Search.Indexer.reindex_from_db/1` discovers every registered module via `modules/0` and runs
them — optionally a subset (`only:`) and/or with per-module options that each module can act on (e.g.
`users: :local | :remote | :all`) by implementing `base_query/1` (which receives those opts).

Lives in `bonfire_common` (not `bonfire_search`) so any extension can register without a compile-time
dependency on `bonfire_search` (which depends on them, not vice-versa).

# `reindex`

```elixir
@callback reindex(opts :: keyword()) :: any()
```

Runs this module's (re)indexing with the given options (typically `Runner.run(__MODULE__, opts)`)

# `reindex_module`

```elixir
@callback reindex_module() :: module()
```

Declares a reindex module (return `__MODULE__`)

# `modules`

```elixir
@spec modules() :: [atom()]
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
