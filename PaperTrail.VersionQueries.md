# `PaperTrail.VersionQueries`
[🔗](https://github.com/bonfire-networks/paper_trail/blob/main/lib/paper_trail/version_queries.ex#L1)

# `get_current_model`

```elixir
@spec get_current_model(version :: PaperTrail.Version.t()) :: Ecto.Schema.t() | nil
```

Gets the current model record/struct of a version

# `get_version`

```elixir
@spec get_version(record :: Ecto.Schema.t()) :: PaperTrail.Version.t() | nil
```

Gets the last version of a record.

A list of options is optional, so you can set for example the :prefix of the query,
wich allows you to change between different tenants.

# Usage examples:

  iex(1)> PaperTrail.VersionQueries.get_version(record, id)
  iex(1)> PaperTrail.VersionQueries.get_version(record, [prefix: "tenant_id"])
  iex(1)> PaperTrail.VersionQueries.get_version(ModelName, id)
  iex(1)> PaperTrail.VersionQueries.get_version(ModelName, id, [prefix: "tenant_id"])

# `get_version`

```elixir
@spec get_version(model :: module(), id :: pos_integer()) ::
  PaperTrail.Version.t() | nil
@spec get_version(record :: Ecto.Schema.t(), options :: keyword() | []) ::
  PaperTrail.Version.t() | nil
```

# `get_version`

```elixir
@spec get_version(model :: module(), id :: pos_integer(), options :: keyword() | []) ::
  PaperTrail.Version.t() | nil
```

# `get_versions`

```elixir
@spec get_versions(record :: Ecto.Schema.t()) :: [PaperTrail.Version.t()]
```

Gets all the versions of a record.

A list of options is optional, so you can set for example the :prefix of the query,
wich allows you to change between different tenants.

# Usage examples:

  iex(1)> PaperTrail.VersionQueries.get_versions(record)
  iex(1)> PaperTrail.VersionQueries.get_versions(record, [prefix: "tenant_id"])
  iex(1)> PaperTrail.VersionQueries.get_versions(ModelName, id)
  iex(1)> PaperTrail.VersionQueries.get_versions(ModelName, id, [prefix: "tenant_id"])

# `get_versions`

```elixir
@spec get_versions(model :: module(), id :: pos_integer()) :: [PaperTrail.Version.t()]
@spec get_versions(record :: Ecto.Schema.t(), options :: keyword() | []) :: [
  PaperTrail.Version.t()
]
```

Gets all the versions of a record given a module and its id

# `get_versions`

```elixir
@spec get_versions(model :: module(), id :: pos_integer(), options :: keyword() | []) ::
  [
    PaperTrail.Version.t()
  ]
```

# `has_version?`

```elixir
@spec has_version?(record :: Ecto.Schema.t()) :: boolean()
```

# `has_version?`

```elixir
@spec has_version?(model :: module(), id :: pos_integer()) :: boolean()
@spec has_version?(record :: Ecto.Schema.t(), options :: keyword() | []) :: boolean()
```

# `has_version?`

```elixir
@spec has_version?(model :: module(), id :: pos_integer(), options :: keyword() | []) ::
  boolean()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
