# `Bonfire.Files.Definition`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/definitions/definition.ex#L2)

Base for the uploaders: checks media types parsed through magic bytes instead of file extensions, which can be modified by the user.

It defines `versions/0` (from `@versions`, `[:default]` unless the uploader sets it), a catch-all `transform/2` returning `:noaction` after the uploader's own clauses, `async/0` and `filename/2`.

# `allowed_media_types`

```elixir
@callback allowed_media_types() :: [binary()] | :all
```

# `max_file_size`

```elixir
@callback max_file_size() :: [integer()] | :all
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
