# `Entrepot.Storage`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/storage.ex#L1)

A behaviour module defining the interface for storage backends.

This module specifies the callbacks that must be implemented by any storage backend
used with Entrepôt.

# `locator_id`

```elixir
@type locator_id() :: String.t()
```

# `option`

```elixir
@type option() :: {atom(), any()}
```

# `delete`

```elixir
@callback delete(locator_id()) :: :ok | {:error, String.t()}
```

# `delete`

```elixir
@callback delete(locator_id(), [option()]) :: :ok | {:error, String.t()}
```

Deletes a file from the storage backend.

## Parameters

- `locator_id`: The unique identifier of the file to be deleted.
- `opts`: Optional list of options.

## Returns

- `:ok`: If the file was successfully deleted.
- `{:error, String.t()}`: An error message if the file cannot be deleted.

# `exists?`

```elixir
@callback exists?(locator_id()) :: boolean()
```

# `exists?`

```elixir
@callback exists?(locator_id(), [option()]) :: boolean()
```

Whether a file is stored, without reading it.

## Parameters

- `locator_id`: The unique identifier of the stored file.
- `opts`: Optional list of options.

## Returns

- `true` / `false`: The file is there, or it is not.

A storage error (eg. a permission or network error) raises: it is not `false`, as the file may be there.

# `list`
*optional* 

```elixir
@callback list(prefix :: String.t()) :: {:ok, [locator_id()]} | {:error, term()}
```

# `list`
*optional* 

```elixir
@callback list(prefix :: String.t(), [option()]) ::
  {:ok, [locator_id()]} | {:error, term()}
```

Lists the ids of the files stored under a prefix.

## Parameters

- `prefix`: A directory-like prefix, eg. `"data/uploads/<creator_id>/"`.
- `opts`: Optional list of options. `:until` is a function of the ids listed so far: once it returns true, no further page is fetched (a storage that lists in pages, as S3 does).

## Returns

- `{:ok, [locator_id]}`: The ids under the prefix. With `:until`, at least those of the pages fetched.
- `{:error, term()}`: The listing failed. Never an empty list in its place.

# `path`

```elixir
@callback path(locator_id()) :: binary() | nil
```

# `path`

```elixir
@callback path(locator_id(), [option()]) :: binary() | nil
```

Retrieves the local filesystem path of the stored file, if applicable.

## Parameters

- `locator_id`: The unique identifier of the stored file.
- `opts`: Optional list of options.

## Returns

- `binary()`: The local filesystem path of the file.
- `nil`: If a local path is not applicable or available.

# `put`

```elixir
@callback put(Entrepot.Upload.t()) :: {:ok, locator_id()} | {:error, String.t()}
```

# `put`

```elixir
@callback put(Entrepot.Upload.t(), [option()]) ::
  {:ok, locator_id()} | {:error, String.t()}
```

Stores a file in the storage backend.

## Parameters

- `upload`: An `Upload` struct representing the file to be stored.
- `opts`: Optional list of options.

## Returns

- `{:ok, locator_id}`: The unique identifier of the stored file.
- `{:error, String.t()}`: An error message if the file cannot be stored.

# `read`

```elixir
@callback read(locator_id()) :: {:ok, binary()} | {:error, String.t()}
```

# `read`

```elixir
@callback read(locator_id(), [option()]) :: {:ok, binary()} | {:error, String.t()}
```

Reads the contents of the stored file.

## Parameters

- `locator_id`: The unique identifier of the stored file.
- `opts`: Optional list of options.

## Returns

- `{:ok, binary()}`: The contents of the file.
- `{:error, String.t()}`: An error message if the file cannot be read.

# `stream`

```elixir
@callback stream(locator_id()) :: IO.Stream.t() | File.Stream.t() | Stream.t()
```

# `stream`

```elixir
@callback stream(locator_id(), [option()]) :: IO.Stream.t() | File.Stream.t() | Stream.t()
```

Creates a stream for reading the contents of the stored file.

## Parameters

- `locator_id`: The unique identifier of the stored file.
- `opts`: Optional list of options.

## Returns

- `IO.Stream.t()` | `File.Stream.t()` | `Stream.t()`: A stream for reading the file contents.

# `url`

```elixir
@callback url(locator_id()) :: binary() | nil
```

# `url`

```elixir
@callback url(locator_id(), [option()]) :: binary() | nil
```

Generates a URL for accessing the stored file.

## Parameters

- `locator_id`: The unique identifier of the stored file.
- `opts`: Optional list of options.

## Returns

- `binary()`: The URL for accessing the file.
- `nil`: If a URL cannot be generated.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
