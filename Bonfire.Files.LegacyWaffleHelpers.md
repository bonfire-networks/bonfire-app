# `Bonfire.Files.LegacyWaffleHelpers`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/legacy_waffle_helpers.ex#L1)

What the migration of Waffle-era media (a `path` that isn't a URL, no `file`) needs: which uploader stored a row, and the `%Entrepot.Locator{}` of its file. Used by `Bonfire.Files.DataMigrations.MigrateWaffleEraFiles`.

# `delete_files`

Deletes every version's file of a Waffle-era `media`.

# `legacy_locator`

The `%Entrepot.Locator{}` of a file Waffle stored for `media` (a `path` and no `file`): `storage_dir`, the name, and the extension that version's file had. Nil for a remote `path` or a version the `definition` doesn't have.

# `local_path`

The local path of a Waffle-era `media` for `version`, or nil.

# `locator`

The `%Entrepot.Locator{}` to store for a Waffle-era `row` placed with `definition` (see `place_rows/1`): its `:default` file, with the `:thumbnail` file's id in `metadata` where the uploader has that version and the file exists.

A row placed by `:known` is checked on Disk (the `:default` file must exist, the `:thumbnail` is left out if missing), and not on S3, which has no cheap check (a missing file then has a locator to nothing, as its compat URL points at nothing). A row found in a folder was listed already. `{:error, :not_found}` when the `:default` file is missing. A storage error raises.

# `place_rows`

Places the Waffle-era `rows` (maps with `id`, `path`, `creator_id`, `media_type` and `metadata`): the uploader of each, from `metadata["module"]`, else from what references it, else from the folder its file is in (the first that names one). Returns `%{id => {definition, placement}}`, with no entry for a row nothing places (logged), where `placement` is `:known` (named by `module` or by a reference, so its file isn't known to exist) or `{:folder, thumbnail_listed?}` (its file was listed).

Costs, per batch: one query per reference kind, and for the rows left a storage listing per creator (S3: one request per 1,000 keys of that creator's folder, until its rows are found).

# `url`

The URL of a Waffle-era `media` (a `path` and no `file`) for `version`, or nil.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
