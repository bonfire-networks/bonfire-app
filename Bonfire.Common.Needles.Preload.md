# `Bonfire.Common.Needles.Preload`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/repo/needles/preload.ex#L1)

Helpers for preloading `Needle` Pointer associations. See also `Bonfire.Common.Repo.Preload`

# `access_key`

Generates an access function based on a key and default value.

## Examples

    iex> Bonfire.Common.Needles.Preload.access_key(:key)

# `custom_access_key_fun`

Creates a custom access function for nested keys with an optional transformation function.

## Examples

    iex> Bonfire.Common.Needles.Preload.custom_access_key_fun(:key)
    #Function<...>

# `maybe_preload_nested_pointers`

Conditionally preloads nested pointers in object(s) based on provided keys and options.

This function handles various cases including nested keys for preloading. It supports preloading pointers in objects, lists of objects, and nested structures. The function processes lists of keys for deeply nested preloading.

## Parameters
  - `object`: The object in which nested pointers may be preloaded. This can be a map, list, or other data structures.
  - `keys`: A list of nested keys for preloading pointers. The keys can be deeply nested to access and preload pointers at various levels (like in `proload` as opposed to `maybe_preload`)
  - `opts`: Options for preloading, which may include configuration for how pointers are fetched and handled.

## Examples

    iex> Bonfire.Common.Needles.Preload.maybe_preload_nested_pointers(%{key: %{nested_key: %Ecto.AssociationNotLoaded{}}}, [key: [:nested_key]], [])
    %{key: %{nested_key: %LoadedObject{}}}

    iex> Bonfire.Common.Needles.Preload.maybe_preload_nested_pointers(%{edges: []}, [:key], [])
    %{edges: []}

    iex> Bonfire.Common.Needles.Preload.maybe_preload_nested_pointers([%{key: %Ecto.AssociationNotLoaded{}}], [:key], [])
    [%{key: %LoadedObject{}}]

# `maybe_preload_pointer`

Preloads a single pointer if the provided value is a `Needle.Pointer`.

## Examples

    iex> Bonfire.Common.Needles.Preload.maybe_preload_pointer(%Needle.Pointer{...}, [])
    %LoadedObject{}

    iex> Bonfire.Common.Needles.Preload.maybe_preload_pointer("not_a_pointer", [])
    "not_a_pointer"

# `maybe_preload_pointers`

Conditionally preloads pointers in an object based on provided keys and options.

This function handles various cases including tuples with `{:ok, obj}`, maps with an `:edges` key, lists of objects, and individual objects. It supports both single and nested keys for preloading.

## Parameters
  - `object`: The object(s) in which pointers may be preloaded. This can be a map, list, tuple, or other data structures.
  - `keys`: A list of keys or a single key for preloading pointers. Nested keys can be specified for deeper levels of preloading.
  - `opts`: Options for preloading, which may include configuration for how pointers are fetched and handled.

## Examples

    iex> Bonfire.Common.Needles.Preload.maybe_preload_pointers(%{edges: [...]}, [:key], [])
    %{edges: [...]}

    iex> Bonfire.Common.Needles.Preload.maybe_preload_pointers(%{key: %Ecto.AssociationNotLoaded{}}, [:key], [])
    %{key: %LoadedObject{}}

    iex> Bonfire.Common.Needles.Preload.maybe_preload_pointers(%{key: %{nested_key: %Ecto.AssociationNotLoaded{}}}, [:key, :nested_key], [])
    %{key: %{nested_key: %LoadedObject{}}}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
