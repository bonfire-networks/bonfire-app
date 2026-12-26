# `Needle.Migration.Indexable`
[🔗](https://github.com/bonfire-networks/needle/blob/main/lib/migration/indexable.ex#L1)

Helpers for creating indexes on pointer fields in migrations.

`use` it after `use Ecto.Migration`. Indexes are built `CONCURRENTLY` by default, so it turns off the migration's transaction, and Ecto's migration lock too: by default that lock holds a transaction open, which a concurrent build waits for forever.

Limits: without the lock, two nodes starting at the same time can both run the same migration, so only use it in migrations that can run twice (eg. `create_if_not_exists`, which the helpers here use).

# `create_index_for_pointer`

Creates index for a pointer field on a table.

# `create_indexes_for_pointers`

Bulk-creates indexes for pointer fields on a table.

## Examples

    create_indexes_for_pointers(:my_table, [:user_id, :thread_id])
    create_indexes_for_pointers(:my_table, [user_id: [unique: true], thread_id: [unique: false]], [where: "deleted_at IS NULL"])

# `create_pointer_with_index`

Adds a pointer field and an index for it. Note: this uses `alter table` and can't be run in the same migration as the `create table` call for the same table.

## Example
    create_pointer_with_index(:my_table, :thread_id, :strong, Needle.Pointer, unique: false)

# `drop_index_for_pointer`

Drops an index for a pointer field on a table (if it exists). `concurrently` defaults from
`DB_MIGRATE_INDEXES_CONCURRENTLY` like `create_index_for_pointer/3`; a concurrent drop requires
the migration to set `@disable_ddl_transaction true` (done by `use Needle.Migration.Indexable`).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
