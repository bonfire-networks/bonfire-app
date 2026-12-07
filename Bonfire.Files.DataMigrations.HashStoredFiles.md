# `Bonfire.Files.DataMigrations.HashStoredFiles`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/data_migrations/hash_stored_files_data_migration.ex#L1)

Records the `original_hash` of the Media uploaded before hashes were recorded, so a new upload of the same bytes reuses their file (see `Bonfire.Files.OriginalHash`).

Only a document (`Bonfire.Files.DocumentUploader`, which stores the bytes unchanged) on Disk qualifies: any other definition transforms the file, so its stored bytes are not the original's and cannot give the hash. A row whose file is missing is logged and left as it is. A row whose hash another live row already holds (two old uploads of the same bytes, or a row that reuses another's file) is left too, so a hash stays on one row. Safe to re-run: a row with a hash is no longer selected, and the write never overwrites one.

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
