# `Bonfire.API.MastoCompat.Helpers`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/helpers.ex#L2)

Shared helper functions for Mastodon API mappers.

This module provides common utilities used across mappers to safely
extract and transform data from Bonfire structures to Mastodon format.

# `atom_keys`

`pipeline_modifier` for `Absinthe.run/3`: atom keys and unserialised scalars, as `@graphql` gives (`Absinthe.run`'s `result_phase:` is ignored by `Pipeline.for_document/2`).

# `deep_struct_to_map`

Recursively converts structs to JSON-safe values.

Handles DateTime, NaiveDateTime, Date, and Ecto NotLoaded associations.
Can optionally filter out nil values and drop unknown struct types.

## Options

- `:filter_nils` - Remove nil values from maps and lists (default: false)
- `:drop_unknown_structs` - Return nil for unrecognized structs instead of converting to map (default: false)

## Examples

    iex> deep_struct_to_map(%{date: ~U[2024-01-15 10:30:00Z]})
    %{date: "2024-01-15T10:30:00Z"}

    iex> deep_struct_to_map(%{value: nil}, filter_nils: true)
    %{}

    iex> deep_struct_to_map(%Ecto.Association.NotLoaded{})
    nil

# `default_visibility`

The user's default boundary preset as a Mastodon visibility, for `/api/v1/preferences`, `source.privacy` and a ScheduledStatus: apps post with what these say, so it is never wider than the preset (B49 decision 5, review R1). Mastodon has no `local`, and its `unlisted` and `private` reach remote people, so `local`, `mentions`, `private` and a custom preset are all `direct`.

# `get_field`

Safely get a field from a map or struct, handling nil and NotLoaded associations.

Returns `nil` for:
- nil input
- Empty maps
- NotLoaded Ecto associations
- Non-map inputs
- Missing keys

## Examples

    iex> get_field(%{name: "test"}, :name)
    "test"

    iex> get_field(nil, :name)
    nil

    iex> get_field(%{}, :name)
    nil

    iex> get_field(%{assoc: %Ecto.Association.NotLoaded{}}, :assoc)
    nil

# `get_fields`

Get the first non-nil value from a map by trying multiple keys in order.

Useful when data can come from either GraphQL (with aliased field names)
or directly from Ecto (with raw schema field names).

## Examples

    iex> get_fields(%{display_name: "Alice"}, [:display_name, :name])
    "Alice"

    iex> get_fields(%{name: "Bob"}, [:display_name, :name])
    "Bob"

    iex> get_fields(%{other: "value"}, [:display_name, :name])
    nil

    iex> get_fields(%{"avatar" => "url"}, [:avatar, "avatar", :icon, "icon"])
    "url"

# `normalize_hashtag`

Normalize a hashtag string for querying.

Removes # prefix if present and handles case normalization.
Uses Bonfire's hashtag normalization if available, otherwise
falls back to simple lowercase.

## Examples

    iex> normalize_hashtag("#Bonfire")
    "bonfire"

    iex> normalize_hashtag("ELIXIR")
    "elixir"

    iex> normalize_hashtag(nil)
    ""

# `run_published`

Runs a `feedActivity` subscription document once with `root` as the published activity, as `Absinthe.Subscription.Local` does: no subscribe step, so no topic check (the caller has matched topics).

# `run_query`

Runs a GraphQL document as `current_user`, with atom keys (`atom_keys/2`).

# `to_string_safe`

Converts a value to string, handling nil gracefully.

## Examples

    iex> to_string_safe(123)
    "123"

    iex> to_string_safe(nil)
    nil

    iex> to_string_safe("already_string")
    "already_string"

# `validate_and_return`

Validates an entity against a schema module and returns the valid entity or nil.

Logs warnings for validation failures to aid debugging without crashing.

## Parameters

- `entity` - The map to validate
- `schema_module` - The schema module with a `validate/1` function

## Examples

    iex> validate_and_return(%{"id" => "123"}, Schemas.Status)
    %{"id" => "123", ...}

    iex> validate_and_return(%{}, Schemas.Status)
    nil  # Logs warning about missing required fields

---

*Consult [api-reference.md](api-reference.md) for complete listing*
