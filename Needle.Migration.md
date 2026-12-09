# `Needle.Migration`
[🔗](https://github.com/bonfire-networks/needle/blob/main/lib/migration/migration.ex#L1)

Helpers for writing Pointer-aware migrations.

# `pointer_type`

```elixir
@type pointer_type() :: :strong | :weak | :unbreakable
```

# `add_columns_sql`

SQL adding `{column, sql_type}` columns to `table` in one statement.

# `add_is_not_deleted`

# `add_pointer`

Adds a pointer field inside a `create table` or `create_mixin_table` block.

## Example
    add_pointer(:thread_id, :weak, Needle.Pointer, unique: true)

# `add_pointer_covering_index`

Adds a partial covering index on `pointers_pointer (table_id, id) WHERE deleted_at IS NULL`.

This matches the ubiquitous pointer access shape — virtual-view scans (`table_id = X`),
feed/type filters (`table_id IN (...)`), and keyset pagination (`ORDER BY id DESC`) — all of
which currently fall back to a PK scan that filters by `table_id`/`deleted_at`. The two-column
partial index enables index-only scans (virtual views select only `id`) and serves `id DESC`
via a backward scan, so no `DESC` is needed.

`concurrently` is env-driven (`DB_MIGRATE_INDEXES_CONCURRENTLY`) via `create_index_for_pointer`;
the calling migration must set `@disable_ddl_transaction true` (e.g. `use Needle.Migration.Indexable`).

# `add_pointer_if_not_exists`

Adds a pointer field only if it does not exist, for use in `alter table` blocks.

WARNING: not fully idempotent — ecto_sql renders `add_if_not_exists` + a reference as `ADD COLUMN IF NOT EXISTS ..., ADD CONSTRAINT ..._fkey ...`, and Postgres does NOT skip the constraint clause when the column already exists, so a re-run errors with `duplicate_object`.
Prefer `alter_add_pointer_if_not_exists/4` (which owns the whole `alter table`) in migrations that may run more than once.

## Example
    add_pointer_if_not_exists(:thread_id, :weak, Needle.Pointer, unique: true)

# `alter_add_pointer_if_not_exists`
*macro* 

Idempotently adds a pointer field to an existing table, wrapping its own `alter table`.

Unlike `add_pointer_if_not_exists/4` (for use inside an `alter table` block), this checks whether the column exists first and skips the whole alter when it does, including the FK constraint, which ecto_sql would otherwise re-add unguarded.

## Example
    alter_add_pointer_if_not_exists("bonfire_data_shared_user_accounts", :user_id, :weak)

# `column_exists?`

Whether `column` exists on `table` (both may be atoms or strings), for migration guards.

# `create_mixin_table`
*macro* 

```elixir
@spec create_mixin_table(name :: atom() | binary(), opts :: list(), body :: term()) ::
  nil
```

Creates a mixin table - one with a UID primary key and no trigger

# `create_mixin_view`

Creates a writable view joining `table` with its mixin tables, and the trigger that routes writes to them.

`base_columns` are the table's columns (including `id`) and `mixins` is a list of `{mixin_source, [columns]}` or `{mixin_source, [columns], opts}`.

A mixin is left-joined, so a row with no mixin row still shows. With `required: true` it is inner-joined instead, which lets an index on its columns serve an order or filter on them (a left join has to join every row before it can order), but a row with no mixin row then disappears from the view: every row must have one, even with only nulls. Inserts through the view always write one; a data move must too.

The view selects `t.*`, so drop a column from `table` (once its data is moved into the mixin) before creating a view that takes the same column from a mixin, else Postgres refuses the view with `column specified more than once`.

# `create_pointable_table`
*macro* 

```elixir
@spec create_pointable_table(schema :: atom(), body :: term()) :: term()
```

Creates a pointable table along with its trigger.

# `create_pointable_table`
*macro* 

```elixir
@spec create_pointable_table(schema :: atom(), opts :: Keyword.t(), body :: term()) ::
  term()
@spec create_pointable_table(source :: binary(), id :: binary(), body :: term()) ::
  term()
```

# `create_pointable_table`
*macro* 

```elixir
@spec create_pointable_table(
  source :: binary(),
  id :: binary(),
  opts :: Keyword.t(),
  body :: term()
) ::
  term()
```

# `create_random_table`
*macro* 

Creates a random table - one with a UUID v4 primary key.

# `create_virtual`

# `create_virtual`

# `create_virtual_trigger_function`

# `drop_columns_sql`

SQL dropping `columns` from `table` in one statement, skipping any it no longer has.

# `drop_mixin_table`

```elixir
@spec drop_mixin_table(name :: atom() | binary()) :: nil
```

Drops a mixin table.

# `drop_mixin_view`

Drops a view made by `create_mixin_view/4`, with its trigger function.

# `drop_pointable_table`

```elixir
@spec drop_pointable_table(schema :: atom()) :: nil
```

Drops a pointable table

# `drop_pointable_table`

```elixir
@spec drop_pointable_table(name :: binary(), id :: binary()) :: nil
```

# `drop_pointer_covering_index`

# `drop_random_table`

```elixir
@spec drop_random_table(name :: atom() | binary()) :: nil
```

Drops a random table.

# `drop_table`

# `drop_virtual`

# `drop_virtual`

# `ensure_mixin_view`

Makes the writable view of `table` right again, whatever state an earlier run left it in: for a migration that changes the table's columns and then needs the view made again, in place of `drop_mixin_view/1`, `flush/0` and `create_mixin_view/4`.

Any of the mixins' columns still on `table` (a data move that only part ran, or ran for fewer columns) are copied into the mixin (`mixin_copy_sql/2`) and dropped from the table, then the view is dropped if it exists and made again from the table's columns. Where nothing is left to move this is just that drop and create. `mixins` as in `create_mixin_view/4`.

# `init_pointers`

```elixir
@spec init_pointers() :: nil
```

When migrating up: initialises the pointers database.
When migrating down: deinitialises the pointers database.

# `init_pointers`

```elixir
@spec init_pointers(direction :: :up | :down) :: nil
```

Given `:up`: initialises the pointers database.
Given `:down`: deinitialises the pointers database.

# `init_pointers_ulid_extra`

# `migrate_virtual`

# `migrate_virtual`

# `migrate_virtual`

# `mixin_copy_back_sql`

SQL copying a mixin's columns back into `table`, for `move_columns_from_mixins/3`.

# `mixin_copy_sql`

SQL copying a mixin's columns from `table` into the mixin table: every row for a `required` mixin (the view inner-joins it, so a row without one would disappear), else only rows where one of its columns has a value.

# `mixin_view_sql`

The SQL of a view selecting every column of `table` and the listed columns of each mixin, joined on `id` (see `create_mixin_view/4` for `required`).

# `mixin_view_trigger_sql`

The SQL of the trigger function and the `instead of` trigger that make the view from `mixin_view_sql/3` writable.

# `move_columns_from_mixins`

Undoes `move_columns_to_mixins/3`: drops the view, adds the columns back to `table` with the types they have in the mixins, and copies the values back. The mixin rows stay, as other tables may share the mixin.

# `move_columns_to_mixins`

Moves columns of `table` into mixin tables, and creates the writable view (`create_mixin_view/4`) that a schema then uses as its source: copies each mixin's columns (`mixin_copy_sql/2`), drops them from the table, then creates the view from the table's remaining columns. For a migration's `up`; `move_columns_from_mixins/3` is its `down`.

The mixin tables must exist, with the same column names. `mixins` as in `create_mixin_view/4`.

# `pointer`

```elixir
@spec pointer(module :: atom(), type :: pointer_type()) :: term()
```

Creates a strong, weak or unbreakable pointer depending on `type`.

# `strong_pointer`

A reference to a pointer for use with `add/3`. A strong pointer will
be deleted when the thing it's pointing to is deleted.

# `unbreakable_pointer`

A reference to a pointer for use with `add/3`. An unbreakable
pointer will prevent the thing it's pointing to from being deleted.

# `weak_pointer`

A reference to a pointer for use with `add/3`. A weak pointer will
be set null when the thing it's pointing to is deleted.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
