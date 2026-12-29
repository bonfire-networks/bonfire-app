# `Bonfire.Common.Enums`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/enums.ex#L2)

Extra functions to manipulate enumerables, basically an extension of `Enum`

# `access_keys`

# `all_ok?`

Checks if all tuples in the enumerable are `:ok`.

## Examples

    iex> Bonfire.Common.Enums.all_ok?([{:ok, 1}, {:ok, 2}])
    true

    iex> Bonfire.Common.Enums.all_ok?([{:ok, 1}, {:error, "failed"}])
    false

# `all_oks_or_error`

Filters the given value or enumerable and if it contains any `:error` tuple, return an `:error` tuple with a list of error values, other return an `:ok` tuple with a list of values.

## Examples

    iex> Bonfire.Common.Enums.all_oks_or_error([{:ok, 1}, {:error, "failed"}])
    {:error, ["failed"]}

    iex> Bonfire.Common.Enums.all_oks_or_error([{:ok, 2}, {:ok, 3}])
    {:ok, [2, 3]}

    iex> Bonfire.Common.Enums.all_oks_or_error({:error, "failed"})
    {:error, ["failed"]}

    iex> Bonfire.Common.Enums.all_oks_or_error({:ok, 1})
    {:ok, [1]}

# `as_form_params`

Params as a form would send them: keys written as input names (`"ui[theme][name]"`) nested into maps, as a browser's form submission is.

For params that arrive flat, such as the values of a button that saves on click (`phx-value-<input name>`), so they can go wherever a form's params go. Keys that are not input names are kept as they are, and merged with the nested ones.

## Examples

    iex> as_form_params(%{"notifications[email][react]" => "true", "scope" => "user"})
    %{"notifications" => %{"email" => %{"react" => "true"}}, "scope" => "user"}

    iex> as_form_params(%{"a" => %{"b" => "1"}, "a[c]" => "2"})
    %{"a" => %{"b" => "1", "c" => "2"}}

    iex> as_form_params(%{"plain" => "1"})
    %{"plain" => "1"}

# `atom_keys?`

# `attr_get_id`

Gets the value of a key in a map and returns the ID of that value (i.e. either the :id field of that association, or the value itself).

# `avg`

Arithmetic mean of a list of numbers (0 for an empty list), rounded by default (pass `round: false` for the exact float).

## Examples

    iex> avg([1, 2, 3, 4])
    3

    iex> avg([1, 2], round: false)
    1.5

    iex> avg([])
    0

# `count_where`

Counts the number of items in an enumerable that satisfy the given function.

## Examples

    iex> Bonfire.Common.Enums.count_where([1, 2, 3, 4, 5], fn x -> rem(x, 2) == 0 end)
    2

    iex> Bonfire.Common.Enums.count_where([:ok, :error, :ok], &(&1 == :ok))
    2

# `de_struct`

Converts a struct to a plain map, dropping only `:__meta__` (whose `source` is the struct's table) and `:__struct__`, and KEEPING everything else, including loaded-nil assocs. Unlike `struct_to_map/2` it does not filter out empty (`nil`/`NotLoaded`) values, so it's suitable as the input to `struct/2` when re-typing (e.g. resolving a `Needle.Pointer` to its concrete type while preserving a local object's loaded `:peered` == nil).

## Examples

    iex> m = de_struct(%URI{host: nil, path: "/x"})
    iex> {is_struct(m), Map.has_key?(m, :host), m.path}
    {false, true, "/x"}

    iex> de_struct("not a struct")
    "not a struct"

# `deep_merge`

Recursively merges two data structures (`left` and `right`), which can be structs, maps or lists.
If `left` and `right` are `Ecto.Changeset`s, `merge_changesets/2` is called on them.
If `left` is a struct, a similar struct is returned with the merged values.
If `left` and `right` are lists, they are concatenated unless `:replace_lists` option is set to `true`.

# `deep_merge_reduce`

Deep merges a list of maps or keyword lists into a single map.

# `fetch_in`

Fetches the value at a path of keys in nested maps and keyword lists: `{:ok, value}`, or `:error` when the path is not there. Unlike `get_in/2` and `Bonfire.Common.E.ed/3`, a `nil` that is set is found (`{:ok, nil}`), keys are matched exactly as given (no atom/string variant is tried), and a list that is not a keyword list is a value, not something to search in.

    iex> fetch_in(%{a: %{b: 1}}, [:a, :b])
    {:ok, 1}

    iex> fetch_in(%{a: nil}, [:a])
    {:ok, nil}

    iex> fetch_in(%{a: %{}}, [:a, :b])
    :error

    iex> fetch_in([a: [b: 2]], [:a, :b])
    {:ok, 2}

    iex> fetch_in(%{"a" => 1}, [:a])
    :error

    iex> fetch_in([free: false], ["gold"])
    :error

    iex> fetch_in(%{a: [1, 2]}, [:a, :b])
    :error

    iex> fetch_in(%{a: 1}, [])
    {:ok, %{a: 1}}

# `filter_empty`

Takes a value and a fallback value. If the value is empty (e.g. an empty map, a non-loaded association, an empty list, an empty string, or nil), the fallback value is returned.

For lists and maps, empty elements/values are removed at the top level. By default, does NOT recurse into nested structures. Pass `recurse: true` as a third argument to `filter_empty/3` to deeply filter nested lists/maps.

# `filter_empty`

Like `filter_empty/2` but with options. Pass `recurse: true` to deeply filter nested lists/maps (the old default behavior).

# `filter_empty_enum`

Filters empty values from an enumerable. When given key-value pairs, it can either check keys as well, or only filter based on values.

## Examples

    iex> filter_empty_enum([1, nil, 2, "", 3, [], 4, %{}], true)
    [1, 2, 3, 4]

    iex> filter_empty_enum([{:a, 1}, {:b, nil}, {:c, ""}, {:d, 2}], true)
    [a: 1, d: 2]

    iex> filter_empty_enum([{:a, 1}, {:b, nil}, {:c, ""}, {:d, 2}], false)
    [{:a, 1}, {:d, 2}]

    iex> filter_empty_enum([{nil, 1}, {false, nil}, {:b, []}, {:c, 3}], true)
    [c: 3]

    iex> filter_empty_enum([{nil, 1}, {false, nil}, {:b, []}, {:c, 3}], false)
    [{nil, 1}, {:c, 3}]

# `first!`

# `first_ok_if_all_ok`

The strict sibling of `first_ok_or_error/1`: the first result, but only when EVERY result is an `{:ok, _}`, else an `{:error, _}` listing what failed (as `all_oks_or_error/1` does). Use to combine several operations that all have to succeed for the whole to count, while still returning one operation's result rather than a list.

## Examples

    iex> Bonfire.Common.Enums.first_ok_if_all_ok([{:ok, 1}, {:ok, 2}])
    {:ok, 1}

    iex> Bonfire.Common.Enums.first_ok_if_all_ok([{:ok, 1}, {:error, "b"}])
    {:error, ["b"]}

# `first_ok_or_error`

Reduces a list of result tuples to the first `{:ok, _}`, or the last element (typically an
`{:error, _}`) if none are ok. Use to combine several independent operations into one result where
succeeding at *any* of them is enough.

## Examples

    iex> Bonfire.Common.Enums.first_ok_or_error([{:error, "a"}, {:ok, 2}, {:error, "b"}])
    {:ok, 2}

    iex> Bonfire.Common.Enums.first_ok_or_error([{:error, "a"}, {:error, "b"}])
    {:error, "b"}

# `flatter`

Takes a list and recursively flattens it by recursively flattening the head and tail of the list

# `fun`

Applies a function from one of Elixir's `Map`, `Keyword`, `List`, `Tuple` modules depending on the type of the given enumerable, or using a function in `Enum` if no specific one is defined.

## Examples

    > Bonfire.Common.Enums.fun(%{a: 1, b: 2}, :values)
    # runs `Map.values/1`
    [2, 1]

    iex> Bonfire.Common.Enums.fun([a: 1, b: 2], :values)
    # runs `Keyword.values/1`
    [1, 2]

    iex> Bonfire.Common.Enums.fun([1, 2, 3], :first)
    # runs `List.first/1`
    1

    iex> Bonfire.Common.Enums.fun({1, 2}, :sum)
    # runs `Tuple.sum/1`
    3

    iex> Bonfire.Common.Enums.fun({1, 2}, :last)
    # runs `List.last/1` after converting the tuple to a list
    2

    iex> Bonfire.Common.Enums.fun([1, 2, 3], :sum)
    # runs `Enum.sum/1` because there's no `List.sum/1`
    6

# `get_eager`

Attempts to retrieve a value from a data structure (map, keyword list, or list) by key, with flexible matching and fallback support.

- For maps: If given an atom key, tries the atom, then stringified versions.
For string keys, tries the string, then camelCase, then an atomized version (if the atom exists).
- For keyword lists: Only atom keys are supported.
- For lists of maps/structs: Returns a list of values for each element, applying the same logic to each.
- For a list of keys: Returns a list of values for each key, applying the same logic to each.

Returns the fallback if no value is found or if the value is considered empty (nil, empty list, empty map, etc).

## Examples

    iex> get_eager(%{foo: 1}, :foo, :none)
    1
    iex> get_eager(%{foo: 1}, "foo", :none)
    1
    iex> get_eager(%{"bar" => 2, foo: 1}, "bar", :none)
    2
    iex> get_eager(%{"bar" => 2, foo: 1}, :bar, :none)
    2
    iex> get_eager(%{"barBaz" => 3, foo: 1}, :bar_baz, :none)
    3
    iex> get_eager(%{"barBaz" => 3, foo: 1}, "bar_baz", :none)
    3
    iex> get_eager(%{"foo" => 1}, :foo, :none)
    1
    iex> get_eager(%{"foo" => 1}, :bar, :none)
    :none
    iex> get_eager([a: 1, b: 2], :b, :none)
    2
    iex> get_eager([%{id: 1, foo: 2}, %{id: 2, foo: 3}], :foo, :none)
    [2, 3]
    iex> get_eager([%{id: 1, foo: 2}, %{id: 2}], :foo, :none)
    [2]
    iex> get_eager([%{foo: 1}, %{bar: 2}], :foo, :none)
    [1]
    iex> get_eager([%{foo: 1}, %{bar: 2}], :baz, :fallback)
    :fallback
    iex> get_eager(%{foo: 1, bar: 2}, [:foo, :bar], :none)
    [1, 2]
    iex> get_eager([%{foo: 1}, %{bar: 2}], [:foo, :bar], :none) |> List.flatten()
    [1, 2]
    iex> get_eager(%{}, :foo, :fallback)
    :fallback
    iex> get_eager(nil, :foo, :fallback)
    :fallback
    iex> get_eager([a: 1, b: nil], :b, :fallback)
    :fallback

# `get_in_access_keys`

# `get_in_access_keys!`

# `group`

Like `Enum.group_by/3`, except children are required to be unique (will throw otherwise!) and the resulting map does not wrap each item in a list.

## Examples

    iex> Bonfire.Common.Enums.group([1, 2, 3], fn x -> x end)
    %{1 => 1, 2 => 2, 3 => 3}

    > Bonfire.Common.Enums.group([:a, :b, :b, :c], fn x -> x end)
    ** (throw) "Expected a unique value"

# `group_map`

Groups an enumerable by a function that returns key-value pairs, ensuring that keys are unique.

## Examples

    iex> Bonfire.Common.Enums.group_map([:a, :b, :c], fn x -> {x, to_string(x)} end)
    %{a: "a", b: "b", c: "c"}

    > Bonfire.Common.Enums.group_map([1, 2, 2, 3], fn x -> {x, x * 2} end)
    ** (throw) "Expected a unique value"

# `has_duplicates?`

Checks if the given list contains any duplicates. Takes an optional function that can be used to extract and/or compute the value to compare for each element in the list.

# `has_error?`

Returns true only if the value explicitly contains an `:error` result tuple.

Checks if there are any `:error` tuples in the enumerable.

## Examples

    iex> Bonfire.Common.Enums.has_error?([{:ok, 1}, {:error, "failed"}])
    true

    iex> Bonfire.Common.Enums.has_error?([{:ok, 1}])
    false

# `has_ok?`

Checks if there are any `:ok` tuples in the enumerable.

## Examples

    iex> Bonfire.Common.Enums.has_ok?([{:ok, 1}, {:error, "failed"}])
    true

    iex> Bonfire.Common.Enums.has_ok?([{:error, "failed"}])
    false

# `has_tuple_key?`

Checks if there are any tuples with the given key in the enumerable.

## Examples

    iex> Bonfire.Common.Enums.has_tuple_key?([{:ok, 1}, {:error, "failed"}], :ok)
    true

    iex> Bonfire.Common.Enums.has_tuple_key?([{:ok, 1}], :error)
    false

# `id`

Extracts a binary ID from various data structures, such as a map containing the key :id or "id", a changeset, or a tuple containing the atom :id.

# `ids`

Extracts the IDs from a list of maps, changesets, or other data structures and returns a list of these IDs.

      iex> ids([%{id: 1, name: "Alice"}, %{id: 2, name: "Bob"}])
      [1, 2]

      iex> ids(%{id: 3})
      [3]

# `input_to_atoms`

Takes a data structure and converts any keys in maps to (previously defined) atoms, recursively. By default any unknown string keys will be discarded. It can optionally also convert string values to known atoms as well.

# `input_to_value`

Converts input to value based on the provided options.

## Examples

    iex> input_to_value("42", false, true, nil, true, nil, true)
    42

    iex> input_to_value("Bonfire.Common", false, true, nil, true, nil, false)
    Bonfire.Common

    iex> input_to_value("bonfire_common", false, true, nil, true, nil, false)
    :bonfire_common

    iex> input_to_value("unknown_example_string", false, true, nil, true, nil, false)
    "unknown_example_string"

# `map_filter_empty`

Recursively filters `nil` and `NotLoaded` values from a map. `opts[:preserve_nils]` retains loaded-`nil` values (a *loaded* assoc that happens to be nil, e.g. a local actor's `:shared_user` or object's `:peered`); `NotLoaded` (unloaded) assocs are ALWAYS dropped.

# `map_grouped`

Groups `list` by `key_fn` (called on each item), calls `fun` once per group with that group's items, and returns the results in the order of `list`. Groups run in order of first appearance.

`fun` takes a list and must return a list of the same length, in the same order. A list with one group, which is the common case, calls `fun` once with the whole list. An empty list does not call `fun`.

Groups run in order of first appearance, and results come back in input order (here the evens first, because `2` comes first):

      iex> map_grouped([2, 1, 3], &rem(&1, 2), fn group -> Enum.map(group, &{group, &1}) end)
      [{[2], 2}, {[1, 3], 1}, {[1, 3], 3}]

One group means one call with the whole list (each result holds the list `fun` received):

      iex> map_grouped([1, 3, 5], &rem(&1, 2), fn group -> Enum.map(group, &{group, &1}) end)
      [{[1, 3, 5], 1}, {[1, 3, 5], 3}, {[1, 3, 5], 5}]

      iex> map_grouped([], & &1, fn _group -> raise "not called" end)
      []

# `map_key_replace`

Renames a key in a map. Optionally changes the value as well.

# `map_key_replace_existing`

Renames a key in a `map`, only if the key exists in the `map`. Optionally changes the value as well.

# `map_new`

Takes an enumerable object and converts it to a map. If it is not an enumerable, a map is created with the data under a fallback key (`:data` by default).

# `map_put_default`

Checks a map for a value with provided key. If it already exists, the existing value is retained, but if not set or nil, then it is set to the provided default.

# `map_put_in`

Updates a nested map using a list of keys and a value to set. It returns a new map with the updated value at the specified location.

## Examples

    iex> map_put_in(%{}, [:a, :b, :c], 3)
    %{a: %{b: %{c: 3}}}

## Parameters
  * `root` - The initial map (can be an empty map or a populated one).
  * `keys` - A list of keys specifying the path to the value.
  * `value` - The value to set at the specified location.

# `maybe_append`

```elixir
@spec maybe_append([any()], any()) :: [any()]
```

Appends a value to a list, but only if the value is not nil or an empty list. 

# `maybe_elem`

Takes any element, an index and a fallback value. If the element is a Tuple it returns either the tuple value at that index, otherwise it returns the fallback. If the tuple doesn't contain such an index, it raises `ArgumentError`.

# `maybe_flatten`

Flattens the list if provided a list, otherwise just return the input

# `maybe_get`

Attempts to retrieve a value from a map or keyword list by key, returning the fallback if not found.

- For maps: Uses `Map.get/3`.
- For keyword lists: Uses `Keyword.get/3`.
- For other lists: Returns the fallback and logs a warning.
- For all other types: Always returns the fallback.

## Examples

    iex> import Bonfire.Common.Enums
    iex> maybe_get(%{foo: 1}, :foo, :none)
    1
    iex> maybe_get(%{"foo" => 2}, "foo", :none)
    2
    iex> maybe_get([a: 1, b: 2], :b, :none)
    2
    iex> maybe_get([{:a, 1}, {:b, nil}], :b, :none)
    nil
    iex> maybe_get([1, 2, 3], :foo, :fallback)
    :fallback
    iex> maybe_get(nil, :foo, :fallback)
    :fallback
    iex> maybe_get(%{}, :foo, :fallback)
    :fallback

# `maybe_list`

# `maybe_merge_to_struct`

Overlays `precedence` onto `first`, returning a struct (keeping `first`'s type when it is one).

When BOTH sides are structs, `precedence`'s real values and its loaded-`nil`s overlay `first`, but its `%Ecto.Association.NotLoaded{}` are dropped: an unloaded assoc is the absence of data, so letting it overlay would silently discard something `first` had loaded. Pass `preserve_nils: false` to drop `precedence`'s nils too (never clobber at all), or `preserve_struct: true` for a fully-verbatim `precedence` that keeps its `NotLoaded` as well.

## Examples

    iex> # both structs, default (preserve_nils: true): precedence's values AND its nil `host` overlay first
    iex> maybe_merge_to_struct(%URI{host: "a"}, %URI{host: nil, path: "/x"})
    %URI{host: nil, path: "/x"}

    iex> # preserve_nils: false — drop precedence's nils so they don't clobber; first's "a" survives
    iex> maybe_merge_to_struct(%URI{host: "a"}, %URI{host: nil, path: "/x"}, preserve_nils: false)
    %URI{host: "a", path: "/x"}

    iex> # preserve_struct: true — fully verbatim precedence (also keeps NotLoaded assocs)
    iex> maybe_merge_to_struct(%URI{host: "a"}, %URI{host: nil, path: "/x"}, preserve_struct: true)
    %URI{host: nil, path: "/x"}

    iex> # an UNLOADED assoc on precedence never replaces a value first had loaded (its other keys still overlay)
    iex> unloaded = %Ecto.Association.NotLoaded{__field__: :host, __owner__: URI, __cardinality__: :one}
    iex> merged = maybe_merge_to_struct(%URI{host: "loaded"}, %URI{host: unloaded, path: "/x"})
    iex> {merged.host, merged.path}
    {"loaded", "/x"}

    iex> # preserve_struct: true opts out — precedence verbatim, so its unloaded assoc DOES overlay
    iex> unloaded = %Ecto.Association.NotLoaded{__field__: :host, __owner__: URI, __cardinality__: :one}
    iex> merged = maybe_merge_to_struct(%URI{host: "loaded"}, %URI{host: unloaded}, preserve_struct: true)
    iex> match?(%Ecto.Association.NotLoaded{}, merged.host)
    true

    iex> # struct first, plain-map precedence: overlay the given keys onto first
    iex> maybe_merge_to_struct(%URI{host: "a", path: "/old"}, %{path: "/new"})
    %URI{host: "a", path: "/new"}

    iex> # map first: merge as plain maps, precedence winning on shared keys
    iex> maybe_merge_to_struct(%{a: 1}, %{a: 2, b: 3})
    %{a: 2, b: 3}

    iex> # nil first: return precedence unchanged
    iex> maybe_merge_to_struct(nil, %{a: 1})
    %{a: 1}

    iex> # nil precedence: return first unchanged, for any `first` (struct, map, or other value)
    iex> maybe_merge_to_struct(%URI{host: "a"}, nil)
    %URI{host: "a"}

    iex> maybe_merge_to_struct([1, 2], nil)
    [1, 2]

# `maybe_put`

Updates a `Map` or `Keyword` with the given `key` and `value`, but only if the `value` is not `nil`, an empty list or an empty string.

# `maybe_to_keyword_list`

Returns a keyword list representation of the input object. If the second argument is `true`, the function will recursively convert nested data structures to keyword lists as well.
Note: make sure that all keys are atoms, i.e. using `input_to_atoms` first, otherwise the enumerable(s) containing a string key won't be converted.

# `maybe_to_map`

Returns a map representation of the input object. If the second argument is `true`, the function will recursively convert nested data structures to maps as well.

# `maybe_to_struct`

Takes a data structure and tries to convert it to a struct, using the optional type provided or some hints in the data (eg. `__type` or `index_type` fields).

NOTE: you may want to call `input_to_atoms/2` on the data first if it contains string keys instead of atoms.

## Examples

    iex> # Convert map with `index_type` to struct (and leave nested map alone, hint: use `maybe_to_structs/1` to also process nested data)
    iex> maybe_to_struct(%{
    ...>   index_type: "Bonfire.Data.Identity.User",
    ...>   id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>   character: %{
    ...>     id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>     username: "test"
    ...>   }
    ...> })
    %Bonfire.Data.Identity.User{
      id: "01JB4E8T1H928QC6E1MP1XDZD8",
      character: %{
        id: "01JB4E8T1H928QC6E1MP1XDZD8",
        username: "test"
      }
    }

    iex> # Map to a specific struct (ignores hints in data)
    iex> maybe_to_struct(%{
    ...>   index_type: "Bonfire.Data.Identity.User",
    ...>   id: "01JB4E8T1H928QC6E1MP1XDZD8"
    ...> }, Bonfire.Data.Identity.Character)
    %Bonfire.Data.Identity.Character{
      id: "01JB4E8T1H928QC6E1MP1XDZD8"
    }

    iex> # Struct to a different structm a VERBATIM re-type by default (carries fields over), so we
    iex> # assert the type + id rather than full-struct equality (unloaded assocs keep the source's owner)
    iex> r = maybe_to_struct(%Bonfire.Data.Identity.User{id: "01JB4E8T1H928QC6E1MP1XDZD8"}, Bonfire.Data.Identity.Character)
    iex> {r.__struct__, r.id}
    {Bonfire.Data.Identity.Character, "01JB4E8T1H928QC6E1MP1XDZD8"}

# `maybe_to_structs`

Takes a data structure and recursively converts any known keys to atoms and then tries to
recursively convert any maps to structs, using hints in the data (eg. `__type` or `index_type` fields) or related schemas (eg. mixins).

NOTE: you may want to call `input_to_atoms/2` on the data first if it contains string keys instead of atoms.

## Examples

    iex> # Nested maps with `index_type` or `__typename`
    iex> maybe_to_structs(%{
    ...>   index_type: "Bonfire.Data.Identity.User",
    ...>   id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>   character: %{
    ...>     __typename: Bonfire.Data.Identity.Character,
    ...>     id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>     username: "test"
    ...>   }
    ...> })
    %Bonfire.Data.Identity.User{
      id: "01JB4E8T1H928QC6E1MP1XDZD8",
      character: %Bonfire.Data.Identity.Character{
        id: "01JB4E8T1H928QC6E1MP1XDZD8",
        username: "test"
      }
    }
    iex> # Nested maps with `index_type` on top-level and nested mixin with no hint of type (gets inferred from the parent schema)
    iex> maybe_to_structs(%{
    ...>   index_type: "Bonfire.Data.Identity.User",
    ...>   id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>   character: %{
    ...>     id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>     username: "test"
    ...>   }
    ...> })
    %Bonfire.Data.Identity.User{
      id: "01JB4E8T1H928QC6E1MP1XDZD8",
      character: %Bonfire.Data.Identity.Character{
        id: "01JB4E8T1H928QC6E1MP1XDZD8",
        username: "test"
      }
    }

    iex> # Nested maps with `index_type` on top-level and nested mixin with no ID (gets inferred from the parent schema)
    iex> maybe_to_structs(%{
    ...>   index_type: "Bonfire.Data.Identity.User",
    ...>   id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>   character: %{
    ...>     __typename: Bonfire.Data.Identity.Character,
    ...>     username: "test"
    ...>   }
    ...> })
    %Bonfire.Data.Identity.User{
      id: "01JB4E8T1H928QC6E1MP1XDZD8",
      character: %Bonfire.Data.Identity.Character{
        id: "01JB4E8T1H928QC6E1MP1XDZD8",
        username: "test"
      }
    }

    iex> # Nested maps with `index_type` on top-level and nested mixin with no hint of type or ID (both get inferred from the parent schema)
    iex> maybe_to_structs(%{
    ...>   index_type: "Bonfire.Data.Identity.User",
    ...>   id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>   character: %{
    ...>     username: "test"
    ...>   }
    ...> })
    %Bonfire.Data.Identity.User{
      id: "01JB4E8T1H928QC6E1MP1XDZD8",
      character: %Bonfire.Data.Identity.Character{
        id: "01JB4E8T1H928QC6E1MP1XDZD8",
        username: "test"
      }
    }

    iex> # Nested maps with type override for the top level
    iex> maybe_to_structs(%{
    ...>   index_type: "Bonfire.Data.Identity.User",
    ...>   id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>   character: %{
    ...>     __typename: Bonfire.Data.Identity.Character,
    ...>     id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>     username: "test"
    ...>   }
    ...> }, Needle.Pointer)
    %Needle.Pointer{
      id: "01JB4E8T1H928QC6E1MP1XDZD8",
      character: %Bonfire.Data.Identity.Character{
        id: "01JB4E8T1H928QC6E1MP1XDZD8",
        username: "test"
      }
    }

    iex> # Struct with nested map with `__typename`
    iex> maybe_to_structs(%Bonfire.Data.Identity.User{
    ...>   id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>   character: %{
    ...>     __typename: Bonfire.Data.Identity.Character,
    ...>     id: "01JB4E8T1H928QC6E1MP1XDZD8",
    ...>     username: "test"
    ...>   }
    ...> })
    %Bonfire.Data.Identity.User{
      id: "01JB4E8T1H928QC6E1MP1XDZD8",
      character: %Bonfire.Data.Identity.Character{
        id: "01JB4E8T1H928QC6E1MP1XDZD8",
        username: "test"
      }
    }

# `merge_as_map`

Merges two maps or lists into a single map

# `merge_changesets`

Merges two `Ecto` changesets. If both changesets have a prepare field, the function concatenates the values of the prepare fields. Either way it also calls `Ecto.Changeset.merge/2` operation.

# `merge_keeping_only_first_keys`

Merges two maps while keeping only the keys that exist in the first map.

# `merge_structs_as_map`

# `merge_to_struct`

Merges two maps/structs into a struct. Given a `module` (1st arg), first coerces `first` into that struct type and then overlays `precedence`; without a module it just delegates to `maybe_merge_to_struct/3`.

## Examples

    iex> # with a module: coerce `first` into it, then overlay `precedence`
    iex> merge_to_struct(URI, %{host: "a"}, %{path: "/x"})
    %URI{host: "a", path: "/x"}

    iex> # no module (arity-2): delegates to maybe_merge_to_struct/3 (default preserve_nils: true → precedence's nil wins)
    iex> merge_to_struct(%URI{host: "a"}, %URI{host: nil, path: "/x"})
    %URI{host: nil, path: "/x"}

# `merge_uniq`

# `naughty_to_atoms!`

Turns the keys of a map or list (recursively) into atoms, creating those that don't exist yet, with an error in the logs for each one created at runtime.

Only do this with data whose keys are defined in the code (see `Bonfire.Common.Types.naughty_to_atom!/1`, which is also what to use for a single string). For anything user generated or coming from an HTTP request or socket, see `input_to_atoms/2`.

    iex> naughty_to_atoms!(%{"some_atom" => %{"another" => "text"}})
    %{some_atom: %{another: "text"}}

# `nested_structs_to_json`

JSON of a struct, map or list and the structs in it (as `nested_structs_to_maps/1` turns them into maps), with each `Decimal` written as a JSON number with its exact digits, where Jason would write a string. The other value structs keep their own JSON encoding (a date as a string, a geometry as GeoJSON).

    iex> nested_structs_to_json(%{amount: Decimal.new("0.10")})
    ~s({"amount":0.10})

    iex> nested_structs_to_json(%{items: [%{amount: Decimal.new("5")}], note: "5"})
    ~s({"items":[{"amount":5}],"note":"5"})

    iex> nested_structs_to_json(%{at: ~U[2026-12-02 10:00:00Z]})
    ~s({"at":"2026-12-02T10:00:00Z"})

    iex> nested_structs_to_json(%{at: %Geo.Point{coordinates: {3.5, 50.1}}}) |> Jason.decode!()
    %{"at" => %{"type" => "Point", "coordinates" => [3.5, 50.1]}}

# `nested_structs_to_maps`

Recursively converts all nested structs to maps. Structs that hold a single value (dates, times, `Decimal`, geometries: the `:value_structs` of this module's config, read at compile time) are kept as they are, at any depth.

    iex> nested_structs_to_maps(%{at: ~U[2026-12-02 10:00:00Z], amount: Decimal.new("0.10")})
    %{at: ~U[2026-12-02 10:00:00Z], amount: Decimal.new("0.10")}

    iex> nested_structs_to_maps([a: %{b: Date.new!(2026, 12, 2)}])
    %{a: %{b: ~D[2026-12-02]}}

# `percentile`

The `p`th percentile (0-100) of a list of numbers, with linear interpolation between ranks (0 for an empty list), rounded by default (pass `round: false` for the exact value).

## Examples

    iex> percentile([1, 2, 3, 4, 5], 50)
    3

    iex> percentile([1, 2, 3, 4], 50)
    3

    iex> percentile([1, 2, 3, 4], 50, round: false)
    2.5

    iex> percentile([10, 20], 95)
    20

    iex> percentile([], 99)
    0

# `pick_by_hash`

Picks one item of a list from a seed (eg. an object's id): the same seed always gives the same item, with the seeds spread over the items. `nil` for an empty list.

    iex> pick_by_hash([:a, :b, :c], "seed") == pick_by_hash([:a, :b, :c], "seed")
    true

    iex> pick_by_hash([], "seed")
    nil

# `put_new_in`

This function is used to insert a new value into a nested map data structure, where the path to the location of the value is specified as a list of keys.

When the path is a single-element list, if the key already exists in the map, it returns the original map; otherwise, it inserts the key-value pair.

When the path is a list of more than one key, the first element of the list (key) represents the key for the current level of the nested map, and the remaining elements (path) represent the keys for the nested map at the next level. The function starts by retrieving the value at the current level of the map (if it exists) and updates the map with the new value.

# `schema_type`

Infer the struct or schema type from a map

# `set_default_values`

Ensures that the given keys in the map are not nil, replacing nil values with their provided defaults.

## Examples

    iex> set_default_values(%{"avatar" => nil, "locked" => nil}, %{"avatar" => "", "locked" => false})
    %{"avatar" => "", "locked" => false}

    iex> set_default_values(%{"avatar" => "a.png"}, %{"avatar" => ""})
    %{"avatar" => "a.png"}

# `string_keys?`

# `stringify_keys`

Takes a map or keyword list, and returns a map with any atom keys converted to string keys. It can optionally do so recursively.

# `struct_to_map`

If given a struct, returns a map representation of it. 

## Examples

    iex> struct_to_map(%URI{host: nil, path: "/x"}) |> Map.has_key?(:host)
    false

    iex> struct_to_map(%URI{host: nil, path: "/x"}, false, preserve_nils: true) |> Map.has_key?(:host)
    true

    iex> struct_to_map(%URI{host: nil, path: "/x"}) |> Map.get(:path)
    "/x"

# `uniq_by_id`

Takes a list of maps that have an id field and returns a list with only the unique maps. Uniqueness is determined based on the id field and not the full contents of the maps.

# `unwrap_tuples`

Unwraps tuples from a list of responses based on the specified key.

## Examples

    iex> Bonfire.Common.Enums.unwrap_tuples([{:ok, 1}, {:error, "failed"}, {:ok, 2}], :ok)
    [1, 2]

    iex> Bonfire.Common.Enums.unwrap_tuples([{:ok, 1}, {:error, "failed"}], :error)
    ["failed"]

---

*Consult [api-reference.md](api-reference.md) for complete listing*
