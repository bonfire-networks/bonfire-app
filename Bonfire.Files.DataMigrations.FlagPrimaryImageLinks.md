# `Bonfire.Files.DataMigrations.FlagPrimaryImageLinks`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/data_migrations/flag_primary_image_links_data_migration.ex#L1)

Copies the cover flag that was kept in the metadata of a Media (`metadata["primary_image"]`, `true` or `"true"`) to the `primary_image` column of every link row (`bonfire_files`) of that Media, where it is kept now.

The metadata key is left in place: nothing reads it any more, and it keeps the flag for a rollback. A Media that is the cover of one post and not of another could not exist before, so every link row of a flagged Media is flagged. Safe to re-run: the write only sets the flag on rows that don't have it.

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
