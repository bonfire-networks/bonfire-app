# `Bonfire.Files.DataMigrations.MigrateWaffleEraFiles`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/data_migrations/migrate_waffle_era_files_data_migration.ex#L1)

Gives each media Waffle stored (a `path` that isn't a URL, no `file`) the `%Entrepot.Locator{}` of its file, as `Bonfire.Files.LegacyWaffleHelpers.legacy_locator/3` builds it, so its URL, local path and deletion go through its `file` like a new upload's. No file is copied or moved, and `path` stays as it is.

The uploader of each row comes from `metadata["module"]`, else from what references it, else from the folder its file is in (`Bonfire.Files.LegacyWaffleHelpers.place_rows/1`). A row nothing places, or whose file is missing on Disk, keeps no `file` and is logged, so the compat paths still serve it. Safe to re-run: a row with a `file` is no longer selected, and the write never overwrites one.

# `down`

```elixir
@spec down() :: :ok
```

# `up`

```elixir
@spec up() :: :ok | no_return()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
