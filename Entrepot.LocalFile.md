# `Entrepot.LocalFile`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/local_file.ex#L1)

A file on the local disk that a `Entrepot.Transform` reads, and may replace with a new one. It is an optional building block: nothing here runs unless you call it.

## Fields

  * `path` - where the file is.
  * `file_name` - its name. This is not always the name in `path`: an upload keeps the name the client gave it.
  * `is_tempfile?` - true for a file that a transform made. The caller removes it once done with it.

A function transform can match on these, for example `%{file_name: _, path: _}`.

## Example

As plain code:

    {:ok, file} = Entrepot.LocalFile.new("/tmp/upload/photo.png")
    # %Entrepot.LocalFile{path: "/tmp/upload/photo.png", file_name: "photo.png", is_tempfile?: nil}

    Entrepot.LocalFile.temp_path("webp")
    # "/tmp/ABCDEFGHIJKLMNOPQRSTUVWXYZ234567.webp"

# `t`

```elixir
@type t() :: %Entrepot.LocalFile{
  file_name: binary() | nil,
  is_tempfile?: boolean() | nil,
  path: binary() | nil
}
```

# `new`

```elixir
@spec new(binary() | %{path: binary(), filename: binary()}) ::
  {:ok, t()} | {:error, :invalid_file_path}
```

Builds a file from a local path, or from a map with `path` and `filename` (as `Plug.Upload` has). Gives `{:error, :invalid_file_path}` if nothing is at the path.

# `temp_path`

```elixir
@spec temp_path(nil | t() | atom() | binary(), keyword()) :: binary()
```

A new path in the temp dir, for a file to be written to. It ends in the given extension (with or without its dot), or the extension of the given file's path, or has none.

The `tmp_dir` option sets the directory, which is the system's temp dir by default.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
