# `Entrepot.Uploader`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/uploader.ex#L1)

A behaviour module for implementing custom uploaders.

This module provides a set of callbacks and a macro for easily defining uploaders
that work with different storage backends.

# `option`

```elixir
@type option() :: {atom(), any()}
```

# `storage`

```elixir
@type storage() :: atom()
```

# `build_metadata`

```elixir
@callback build_metadata(Entrepot.Locator.t(), storage(), [option()]) ::
  Keyword.t() | map()
```

Builds metadata for the stored file.

## Parameters

- `locator`: The `Locator` struct representing the stored file.
- `storage`: The storage backend used.
- `opts`: The options used in the storage operation.

## Returns

- A keyword list or map of metadata to be added to the `Locator`.

# `build_options`

```elixir
@callback build_options(any(), storage(), [option()]) :: [option()]
```

Builds options for the storage operation.

## Parameters

- `upload`: The upload to be stored.
- `storage`: The storage backend to use.
- `opts`: Initial list of options.

## Returns

- A list of options to be used in the storage operation.

# `store`

```elixir
@callback store(any(), storage(), [option()]) ::
  {:ok, Entrepot.Locator.t()} | {:error, any()}
```

Stores an upload in the specified storage.

## Parameters

- `upload`: The upload to be stored.
- `storage`: The storage backend to use.
- `opts`: Optional list of options for the storage operation.

## Returns

- `{:ok, Locator.t()}`: A `Locator` struct representing the stored file.
- `{:error, any()}`: An error tuple if the storage operation fails.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
