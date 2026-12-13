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

# `resolve_same_as_default`

Gives a version that is the default file (`"same_as" => "default"`, made when the upload's `max` is the file stored as the default) the id of the stored default file.

# `short_name`

The short name of a definition, used in the name of the files and keys of its versions: the module's last part without `Uploader`, underscored (`Bonfire.Files.IconUploader` gives `"icon"`), or `nil` for an atom that is not a module.

# `store_extra_versions`

Stores the versions of an upload besides its default one, with the definition's own `store/3`, and gives what goes in the locator's metadata (or the error of the first store that failed):
- the thumbnail is stored under the name it has, and its key holds a bare id
- any other version is stored as `<name of the default file without extension>.<definition>-<version><its extension>`, and its key holds a map with the `id`, `width`, `height`, `size` and `mediaType` of the stored file

# `version_value`

What the locator's metadata holds of a stored version: its `id`, and the `width`, `height`, `size` and `mediaType` read from the file at `path`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
