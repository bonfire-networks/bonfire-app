# `Bonfire.Boundaries.Presets`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/presets.ex#L1)

Helpers for looking up boundary preset metadata (label, icon, description) from config.

Merges general content boundary presets (`config :bonfire_boundaries, :presets`) with
dimensional group boundary options (`config :bonfire_boundaries, :preset_dimensions`),
producing a flat slug → metadata map usable by display components.

# `acls_from_preset_boundary_names`

Returns ACLs for a set of preset boundary names.

## Examples

    iex> acls_from_preset_boundary_names(["public"])

# `all`

Returns a flat map of all known slug → metadata, merging general presets and all
dimension options. General presets take priority on slug conflicts.

# `boundaries_normalise`

Normalizes boundaries represented as text or list.

## Examples

    iex> boundaries_normalise("local,public")
    ["local", "public"]

    iex> boundaries_normalise(["local", "public"])
    ["local", "public"]

# `boundaries_normalise_direct`

Like `boundaries_normalise/1` but filters out recognized preset slug strings so only
direct ACL references (ULIDs / `%Acl{}` structs) remain. Preset slugs are handled
separately via `acls_from_preset_boundary_names/1` and should not be passed to
`maybe_add_direct_acl_ids`.

# `boundaries_or_default`

Returns custom boundaries or a default set of boundaries to use

## Examples

    iex> boundaries_or_default(["local"])
    ["local"]

    iex> boundaries_or_default(nil, current_user: me)
    [{"public", "Public"}]

# `boundaries_to_preset_tuple`

Normalises `to_boundaries` input and splits it into `{direct_acl_ids, preset}` where:
- `direct_acl_ids` — real ACL references (ULIDs / `%Acl{}` structs) that should be
  added directly to the controlled object
- `preset` — the resolved preset name (or list of preset slugs) for `base_acls` lookup

Used by `Acls.preset_stereotypes_and_acls/3`.

# `boundary_preset`

Derives the boundary preset tuple from an object's ACL, using the given object type for
context-specific matching. Falls back to `default` (or `nil`) when undetected.

# `default_boundaries`

Returns default boundaries to use based on the provided context.

## Examples

    iex> default_boundaries()
    [{"public", "Public"}]

    iex> default_boundaries(current_user: me)
    [{"local", "Local"}]

# `dim_acls`

Per-dim ACL signatures for back-translating a group's stored boundaries into its (membership, visibility, participation) slugs. Derived from `:preset_acls` and the per-dim `:slug_order` list in `:preset_dimensions`, there's no separate `:group_dim_acls` config to keep in sync.

Slugs with empty ACL signatures (e.g. `archipelago`, `archipelago:contributors`) are filtered out, they're forward-declared but federation-gated, and including them would make every dim ambiguous (an empty subset matches anything). Slugs whose ACL signatures are circle-controlled (e.g. `members:private`,
`group_members`, `moderators`, `invite_only`) are also absent from `:preset_acls` and so naturally don't appear here; they're detected by absence/fallback in the caller.

# `dimension_meta`

Dimension option metadata (label + icon + description) for a given dimension and slug, from
`:bonfire_boundaries, :preset_dimensions` config.

# `dimension_options`

Options map (slug → metadata) for a single dimension, with `l/1` display strings re-localised.

# `dimension_slug_meta`

Raw metadata for ONE dimension slug, unlocalised.

For reading the non-display keys (`role:`, `join_mode:`) without paying to re-localise every label and description in the dimension, which `dimension_options/1` does on each call. Use that one when rendering.

# `dimension_slug_order`

Ordered slug list for a single dimension (identifiers only — no display strings to localise).

# `expected_dimension_acl_ids`

Per dimension, the ordered `{slug, MapSet of ACL ids}` signatures, as `dim_acls/0` gives them, with the ACLs as ids.

# `for_preset`

Looks up metadata for a preset value.

Handles the shapes `{slug, _}`, `slug` (binary), `%{slug: slug}`, and
circle/ACL tuples that already carry their own icon data (returns `nil` for
those so the caller falls through to its own rendering logic).

Returns `nil` when no config entry is found.

# `group_dimension_slugs`

Walks a group's ACLs once and derives its membership / visibility / participation slugs
by matching each ACL id against the slug orderings in `preset_dimensions` config.

Returns `%{membership: slug | nil, visibility: slug | nil, participation: slug | nil}`.
Membership falls back to the most-restrictive slug (`invite_only` by default) when no ACL matches, mirroring `membership_slug/1`; visibility and participation return `nil` so callers
can hide the row.

# `group_icon`

Iconify name for a group's preset, falling back to `default` for custom groups whose dimensions match no preset.

Derived from the group's current dimensions rather than read from a stored slug, so it follows a boundary edit. For a LIST of groups use `group_icons/2`, which resolves them all in one query.

# `group_icons`

Same as `group_icon/2` for several groups at once, returning a map of group id to icon.

`group_listing_dimension_slugs/1` resolves the whole list in one query, and leaves circle-dependent participation as `nil` — which `preset_slug_from_dims/1` accepts as a wildcard, since the configured presets are unique on (membership, visibility).

# `group_listing_dimension_slugs`

Derives the list-facing membership and visibility dimensions for several groups in one query.

Participation that depends on a group-owned circle is intentionally left as `nil`; list cards
only need membership and visibility, and resolving those circles would reintroduce per-group queries.

# `group_preset_meta`

Audience-preset metadata (label + icon + description) for a group preset slug, from
`:bonfire_classify, :group_presets` config. Returns `nil` when slug is `nil` or has no entry.

# `group_row_chip`

Resolves a single glanceable chip for a group in list contexts (directory rows, feed cards).

Prefers the matching audience preset (e.g. `"Private club"`); falls back to the membership
dimension label (e.g. `"On request"`, `"Invite only"`) for custom combinations.

# `icon_from_dims`

The preset icon for dimensions already fetched with `group_listing_dimension_slugs/1`.

# `membership_slug`

Detects the membership dimension slug for a group by scanning all its ACLs.
Uses `Controlleds.list_acls_on_object/1` so it finds global preset ACLs
(not just per-object stereotype ACLs). Falls back to the most restrictive slug.

# `membership_slug_from_acl_ids`

The membership dimension slug for a set of ACL ids (a `MapSet`) already loaded for the object, as `membership_slug/1` reads it after fetching them. Falls back to the most restrictive slug.

# `object_type_config`

The settings of an object type in `:bonfire_boundaries, :object_types` config, where the extension that owns the type declares what it is named by:
- `presets`: `{app, key}` of its presets, a map of slug to `membership`, `visibility` and optionally `participation` dimensions, with a `label`, `icon` and `description`
- `visibility: :post`: the presets' visibility is a post boundary preset (`public`, `local`…), which is how the object's boundary is read, instead of a visibility dimension
- `dimensions`: the dimensions loaded with the object's boundary on a card
An empty list for a type with none.

# `preset_boundary_from_acl`

Converts an ACL to a preset boundary name based on the object type.

## Examples

    iex> preset_boundary_from_acl(%Bonfire.Data.AccessControl.Acl{id: 1})
    {"public", "Public"}
    

# `preset_boundary_tuple_from_acl`

Converts an ACL to a preset boundary tuple based on the object type.

## Examples

    iex> preset_boundary_tuple_from_acl(%Bonfire.Data.AccessControl.Acl{id: 1})
    {"public", "Public"}

    iex> preset_boundary_tuple_from_acl(%Bonfire.Data.AccessControl.Acl{id: 1}, :group)
    {"open", "Open"}

# `preset_dimensions`

Full `:bonfire_boundaries, :preset_dimensions` config (dimension → options/slug_order), with
the `l/1` display strings re-localised per-request for the current locale.

# `preset_meta`

Preset metadata (label, icon, description…) for a preset slug of an object type, from the type's `presets` (see `object_type_config/1`). Returns `nil` when slug is `nil` or has no entry.

# `preset_name`

Returns the name of a preset boundary given a list of boundaries or other boundary representation.

## Examples

    iex> preset_name(["admins", "mentions"])
    "admins"

    iex> preset_name("public_remote", true)
    "public_remote"

# `preset_order`

The general preset slugs offered when choosing who can see a post, in display order.

# `preset_slug_for_dims`

Infers the slug of the preset of an object type (e.g. `"ask_to_attend"` for an event) from a dimension-slug map, by matching against the type's `presets` (see `object_type_config/1`). Returns `nil` when no preset matches.

# `preset_slug_from_dims`

Infers the group preset slug (e.g. `"private_club"`) from a dimension-slug map by matching
against `:bonfire_classify, :group_presets` config. Returns `nil` when no preset matches, so
callers can distinguish "known preset" from "custom / unresolvable".

# `role_verbs`

`:bonfire, :role_verbs` config, with `l/1` display strings re-localised per-request.

# `scopes`

`:bonfire_boundaries, :scopes` config, with `l/1` display strings re-localised per-request.

# `slug_scope`

Returns the scope portion of a dimension slug (the part before the first `:`).
E.g. `"local:preview"` → `"local"`, `"nonfederated"` → `"nonfederated"`.
Falls back to `"global"` when the prefix is not a known scope.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
