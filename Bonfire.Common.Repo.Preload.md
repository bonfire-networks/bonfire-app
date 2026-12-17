# `Bonfire.Common.Repo.Preload`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/repo/preload.ex#L1)

Helpers for preloading Ecto struct associations

# `maybe_follow_pointer_schemas`

Follows any unresolved `%Needle.Pointer{}` values found at `path` within `objects`,
skipping those whose schema role is `:virtual` or `:mixin` (which don't need a DB query).
Also applies any explicit `preload_nested` schema/preload pairs (e.g. `{Schema, assocs}` tuples).
Both are merged into one `maybe_preloads_per_nested_schema/4` call.

# `maybe_preload`

Conditionally preloads associations based on provided options.

## Options

  * `:prune` - when the preload list is a deliberate superset across possible schemas, pass `prune: true` to fit it to the actual schema(s) upfront via reflection (entries that are undefined, or point at a schema whose table is missing, are dropped quietly instead of raising)
  * `:skip_err` - only warn (instead of `err`, which raises in test env) when a batch preload
    raises and gets recovered, or when the upfront walk drops an undefined entry without `prune: true`

Assocs to a schema whose table is missing (see `Bonfire.Common.Repo.MissingTables`) are always dropped. The preload tree is walked upfront only when `prune: true` is given or some table is missing; otherwise the batch is tried as it is, and recovered if it fails. Without `prune: true`, an undefined entry found by the upfront walk is reported as a bug at the call site. Limitation: found by reflection, so entries that can't be resolved to a schema (queries, functions, through-assocs) are kept.
  * `:follow_pointers` - set false to avoid following pointers
  * `:with_cache` - cache preload results (only with `follow_pointers: false`)

## Examples

    iex> maybe_preload(some_struct, [:assoc1, :assoc2])
    %{...}

    iex> maybe_preload({:ok, some_struct}, [:assoc1, :assoc2])
    {:ok, %{...}}

# `maybe_preload_in_opts`

Preloads `preloads` on the object under `key` in a keyword list of options, and puts it back. Options with no struct under `key` (missing, nil, an id) are returned unchanged. Use it to load what the code downstream reads (eg. the current user's settings) once, where the options enter.

## Examples

    iex> maybe_preload_in_opts([current_user: user, boundary: "public"], :current_user, :settings)
    [current_user: %{settings: %Settings{}}, boundary: "public"]

    iex> maybe_preload_in_opts([current_user: "01ABC"], :current_user, :settings)
    [current_user: "01ABC"]

# `maybe_preloads_per_nested_schema`

Conditionally preloads associations for nested schemas.

## Examples

    iex> maybe_preloads_per_nested_schema(objects, path, preloads)
    [%{...}, %{...}]

# `maybe_preloads_per_schema`

Conditionally preloads associations for a schema.

## Examples

    iex> maybe_preloads_per_schema(some_struct, {Schema, [:assoc1, :assoc2]})

    iex> maybe_preloads_per_schema(pointer_struct, {PointerSchema, [:assoc1, :assoc2]})

# `preload_all`

Preloads all associations for a given Ecto struct.

## Examples

    iex> preload_all(some_struct)

# `preload_mixins`

Preloads mixin associations for a given Ecto struct.

## Examples

    iex> preload_mixins(some_struct)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
