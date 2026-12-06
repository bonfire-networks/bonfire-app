# `Bonfire.Classify.ArchivedOntoPointers.DataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/archived_onto_pointers_data_migration.ex#L1)

Moves groups archived before 18 October onto their pointers, as archiving does now (`Categories.soft_delete/2`).

They were archived by `Category`'s own `deleted_at` column, which the schema no longer maps, so without this they'd show as live again. Marking each one's pointer deleted makes Needle delete its row, as archiving does now; its mixins hang off the pointer and stay, and `Categories.unarchive/2` recreates the row with the type read from its members circle.

Run synchronously (`async: false`) by the migration that drops the column, before dropping it (`maybe_up/0`). Safe to re-run: an archive it moved has no row left to select.

# `column_exists?`

Whether `category.deleted_at` is still there to move archives from: the migration dropping it runs this first, and this does nothing once it's gone

# `down`

```elixir
@spec down() :: :ok
```

# `maybe_up`

Moves the archives, if the column is still there, in `repo`: the migration passes its own, so it acts on the database being migrated

# `up`

```elixir
@spec up() :: :ok | no_return()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
