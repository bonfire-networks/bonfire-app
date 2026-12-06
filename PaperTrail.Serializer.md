# `PaperTrail.Serializer`
[🔗](https://github.com/bonfire-networks/paper_trail/blob/main/lib/paper_trail/serializer.ex#L1)

Serialization functions to create a version struct

# `model`

```elixir
@type model() :: struct() | Ecto.Changeset.t()
```

# `options`

```elixir
@type options() :: Keyword.t()
```

# `primary_key`

```elixir
@type primary_key() :: integer() | String.t()
```

# `add_prefix`

```elixir
@spec add_prefix(Ecto.Schema.schema(), nil | String.t()) :: Ecto.Schema.schema()
```

Adds a prefix to the Ecto schema

# `get_item_type`

```elixir
@spec get_item_type(model()) :: String.t()
```

Returns the model type, which is the last module name

# `get_model_id`

```elixir
@spec get_model_id(model()) :: primary_key()
```

Returns the model primary id

# `get_sequence_id`

```elixir
@spec get_sequence_id(model() | String.t()) :: primary_key()
```

Returns the last primary key value of a table

# `make_version_struct`

```elixir
@spec make_version_struct(map(), model(), options()) :: PaperTrail.Version.t()
```

Creates a version struct for a model and a specific changeset action

# `serialize`

```elixir
@spec serialize(nil | Ecto.Changeset.t() | struct()) :: nil | map()
```

Shows DB representation of an Ecto model, filters relationships and virtual attributes from an Ecto.Changeset or %ModelStruct{}

# `serialize_changes`

```elixir
@spec serialize_changes(Ecto.Changeset.t()) :: map()
```

Dumps changes using Ecto fields

---

*Consult [api-reference.md](api-reference.md) for complete listing*
