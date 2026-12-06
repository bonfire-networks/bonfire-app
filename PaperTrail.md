# `PaperTrail`
[🔗](https://github.com/bonfire-networks/paper_trail/blob/main/lib/paper_trail.ex#L1)

# `add_prefix`

# `delete`

```elixir
@spec delete(
  model_or_changeset :: model | Ecto.Changeset.t(model),
  options :: Keyword.t()
) ::
  {:ok, %{model: model, version: PaperTrail.Version.t()}}
  | {:error, Ecto.Changeset.t(model) | term()}
when model: struct()
```

Deletes a record from the database with a related version insertion in one transaction

# `delete!`

```elixir
@spec delete!(
  model_or_changeset :: model | Ecto.Changeset.t(model),
  options :: Keyword.t()
) :: model
when model: struct()
```

Same as delete/2 but returns only the model struct or raises if the changeset is invalid.

# `get_current_model`

# `get_item_type`

# `get_model_id`

# `get_sequence_id`

# `get_version`

# `get_version`

# `get_version`

# `get_versions`

# `get_versions`

# `get_versions`

# `has_version?`

# `has_version?`

# `has_version?`

# `initialise`

Explicitly inserts a non-versioned already existing record into the Versions table

# `insert`

```elixir
@spec insert(changeset :: Ecto.Changeset.t(model), options :: Keyword.t()) ::
  {:ok, %{model: model, version: PaperTrail.Version.t()}}
  | {:error, Ecto.Changeset.t(model) | term()}
when model: struct()
```

Inserts a record to the database with a related version insertion in one transaction

# `insert!`

```elixir
@spec insert!(changeset :: Ecto.Changeset.t(model), options :: Keyword.t()) :: model
when model: struct()
```

Same as insert/2 but returns only the model struct or raises if the changeset is invalid.

# `insert_or_update`

```elixir
@spec insert_or_update(changeset :: Ecto.Changeset.t(model), options :: Keyword.t()) ::
  {:ok, %{model: model, version: PaperTrail.Version.t()}}
  | {:error, Ecto.Changeset.t(model) | term()}
when model: struct()
```

Upserts a record to the database with a related version insertion in one transaction.

# `insert_or_update!`

```elixir
@spec insert_or_update!(changeset :: Ecto.Changeset.t(model), options :: Keyword.t()) ::
  model
when model: struct()
```

Same as insert_or_update/2 but returns only the model struct or raises if the changeset is invalid.

# `make_version_struct`

# `serialize`

# `update`

```elixir
@spec update(changeset :: Ecto.Changeset.t(model), options :: Keyword.t()) ::
  {:ok, %{model: model, version: PaperTrail.Version.t()}}
  | {:error, Ecto.Changeset.t(model) | term()}
when model: struct()
```

Updates a record from the database with a related version insertion in one transaction

# `update!`

```elixir
@spec update!(changeset :: Ecto.Changeset.t(model), options :: Keyword.t()) :: model
when model: struct()
```

Same as update/2 but returns only the model struct or raises if the changeset is invalid.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
