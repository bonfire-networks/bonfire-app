# `Entrepot.Upload`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/upload.ex#L1)

A protocol defining the interface for file uploads.

This protocol should be implemented by any struct that represents an uploadable file.

There are built-in implementations for `Plug.Upload`, `File.Stream, `Stream`, `URI` and `Entrepot.Locator`.

# `t`

```elixir
@type t() :: term()
```

All the types that implement this protocol.

# `contents`

```elixir
@spec contents(struct()) :: {:ok, iodata()} | {:error, String.t()}
```

Retrieves the contents of the upload.

## Returns

- `{:ok, iodata()}`: The contents of the upload.
- `{:error, String.t()}`: An error message if the contents cannot be retrieved.

# `name`

```elixir
@spec name(struct()) :: String.t()
```

Retrieves the name of the upload.

## Returns

- `String.t()`: The name of the upload.

# `path`

```elixir
@spec path(struct()) :: String.t() | nil
```

Retrieves the path of the upload, if available.

## Returns

- `String.t()`: The path of the upload.
- `nil`: If no path is available.

# `stream`

```elixir
@spec stream(struct(), keyword()) :: {:ok, Enumerable.t()} | {:error, term()} | nil
```

Hands out the contents as a stream, for a storage that can write chunk by chunk.

`opts[:fetch_opts]` goes to the fetcher of a `URI`.

The stream may raise while it is read (a body that ends incomplete, a refusal partway). A caller must not take a halted stream for a whole body.

## Returns

- `{:ok, Enumerable.t()}`: the contents, to be read once.
- `{:error, term()}`: the stream could not be opened. The caller must not fall back to `contents/1`.
- `nil`: this upload has no stream (it has a path, or its fetcher cannot stream), so use `path/1` or `contents/1`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
