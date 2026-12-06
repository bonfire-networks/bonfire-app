# `Bonfire.Common.Repo.Delete`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/repo/delete.ex#L1)

Helpers for deleting Ecto data

# `deletion_result`

# `deletion_result!`

# `hard_delete`

```elixir
@spec hard_delete(any()) :: {:ok, any()} | {:error, :deletion_error}
```

Actually deletes an entry from the database.

## Examples

    iex> hard_delete(some_entry)
    {:ok, some_entry}

    iex> hard_delete(non_existent_entry)
    {:error, :deletion_error}

# `hard_delete!`

```elixir
@spec hard_delete!(any()) :: any()
```

Actually deletes an entry from the database, or throws an error.

## Examples

    iex> hard_delete!(some_entry)
    some_entry

    iex> hard_delete!(non_existent_entry)
    ** (RuntimeError) :deletion_error

# `restore_soft_deleted`

Restores what `soft_delete/1` deleted, `{schema, id}`, whichever way it was deleted:

- deleted through its pointer, a virtual: clears the pointer's `deleted_at`, which is all its record is
- deleted through its pointer, a pointable: clears the pointer's `deleted_at` and recreates its record from `fields` (its own columns other than the id), since Needle deleted the record. Its mixins hang off the pointer and were never deleted.
- deleted through its own `deleted_at` column: clears that (`fields` are not needed)

## Examples

    iex> restore_soft_deleted({Bonfire.Classify.Category, id}, %{type: :group})
    {:ok, %Bonfire.Classify.Category{}}

    iex> restore_soft_deleted({Bonfire.Data.Social.Post, id})
    {:ok, %Bonfire.Data.Social.Post{}}

# `schema`

# `soft_delete`

```elixir
@spec soft_delete(any()) :: {:ok, any()} | {:error, :deletion_error}
```

Marks an entry as deleted in the database.

Sets the entry's own `deleted_at` when its schema has one. Otherwise marks its Needle pointer deleted, which for a virtual is the whole soft delete.

Warning: for a pointable (a schema with its own table, eg. `Bonfire.Classify.Category`), marking the pointer deleted makes Needle's trigger DELETE the record from that table, so its own fields are LOST (mixins hang off the pointer and survive). `restore_soft_deleted/2` restores it by recreating the record, from the fields it is given (see Needle's README, "Pointables").

## Examples

    iex> soft_delete(some_entry)
    {:ok, some_entry}

    iex> soft_delete(non_existent_entry)
    {:error, :deletion_error}

# `soft_delete!`

```elixir
@spec soft_delete!(any()) :: any()
```

Marks an entry as deleted in the database or throws an error.

## Examples

    iex> soft_delete!(some_entry)
    some_entry

    iex> soft_delete!(non_existent_entry)
    ** (RuntimeError) :deletion_error

# `soft_delete_changeset`

Creates a changeset for marking an entity as deleted.

## Examples

    iex> soft_delete_changeset(some_entry)
    %Ecto.Changeset{...}

    iex> soft_delete_changeset({SomeSchema, some_entry}, :deleted_at, nil, "was already deleted")
    %Ecto.Changeset{...}

# `undelete`

Marks an entry as not deleted. For a soft-deleted pointable, which has lost its record, use `restore_soft_deleted/2`.

## Examples

    iex> undelete(some_entry)
    {:ok, some_entry}

    iex> undelete(non_existent_entry)
    {:error, :deletion_error}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
