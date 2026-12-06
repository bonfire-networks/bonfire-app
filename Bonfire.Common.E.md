# `Bonfire.Common.E`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/e.ex#L2)

Helper to extract data nested in an object.

Two ways in, and the difference matters: `e/2` and up are **macros** that compile the keys into a `Pathex` path, while `ed/2` and up are plain functions that walk the data at runtime.

Reach for `e` by default. Reach for `ed` in two cases:

- **The keys you look up with might not match the keys in the data**, in either direction: an atom over a string-keyed map, or a string over an atom-keyed one. `ed` tries both, `e` looks up only what you wrote, so `e(%{"title" => "hi"}, :title, nil)` and `e(%{title: "hi"}, "title", nil)` are both nil where `ed` finds the value. A mismatch is the norm for anything that has been through JSON: a decoded request body, an Oban job's arguments, a webhook payload.

- **The key is not known until runtime.** `e` needs its keys written in the code, since it compiles them; a key held in a variable is `ed`'s job.

# `e`

# `e`
*macro* 

Extracts a value from a map or other data structure, or returns a fallback if not present or empty.
If additional arguments are provided, it searches for nested data structures, with the last argument always being the fallback.

A macro, so the keys are compiled into a `Pathex` path and looked up exactly as written. An atom key therefore does not find a string key: `e(%{"title" => "hi"}, :title, nil)` is nil. Use `ed/3` for a map that may have string keys, such as an Oban job's arguments or a decoded request body, and for a key that is only known at runtime.

## Examples

    iex> e(%{key: "value"}, :key, "fallback")
    "value"

    iex> e(%{"key" => "value"}, :key, "fallback")
    "fallback"

    iex> e(%{key: "value"}, "key", "fallback")
    "fallback"

    iex> ed(%{"key" => "value"}, :key, "fallback")
    "value"

    iex> ed(%{key: "value"}, "key", "fallback")
    "value"

    iex> e(%{key: nil}, :key, "fallback")
    "fallback"

    iex> e(%{key: "value"}, :missing_key, "fallback")
    "fallback"

    iex> e(%{key: %Ecto.Association.NotLoaded{}}, :key, "fallback")
    "fallback"

    iex> e(%{key: %Ecto.Association.NotLoaded{}}, :key, :nil!)
    ** (RuntimeError) Required value not found for keys :key in object

    iex> e({:ok, %{key: "value"}}, :key, "fallback") 
    "value"

    iex> e(%{__context__: %{key: "context_value"}}, :key, "fallback") 
    "context_value"

    iex> e(%{a: %{b: "value"}}, :a, :b, "fallback")
    "value"

    iex> e(%{a: %{b: %Ecto.Association.NotLoaded{}}}, :a, :b, "fallback")
    "fallback"

    iex> e(%{a: %{b: %Ecto.Association.NotLoaded{}}}, :a, :b, :nil!)
    ** (RuntimeError) Required value not found for keys [:a, :b] in object

    iex> e(%{a: %{b: %Ecto.Association.NotLoaded{}}}, :a, :b, :c, :nil!)
    ** (RuntimeError) Required value not found for keys [:a, :b, :c] in object

    iex> e(%{a: %{b: nil}}, :a, :b, "fallback")
    "fallback"

    iex> e(%{a: %{b: %{c: "value"}}}, :a, :b, :c, "fallback")
    "value"

    iex> e(%{a: %{b: %{c: "value"}}}, :a, :b, :c, :d, "fallback")
    "fallback"

    iex> e(%{a: %{b: %{c: %{d: "value"}}}}, :a, :b, :c, :d, "fallback")
    "value"

    iex> e(%{a: %{b: %{c: %{d: "value"}}}}, :a, :b, :c, :d, :ed, "fallback")
    "fallback"

    iex> e(%{a: %{b: %{c: %{d: %{e: "value"}}}}}, :a, :b, :c, :d, :e, "fallback")
    "value"

# `e`
*macro* 

# `e`
*macro* 

# `e`
*macro* 

# `e`
*macro* 

# `e`
*macro* 

# `e_fallback_ed`

# `ed`

Returns a value if it is not empty, or a fallback value if it is empty.

This function delegates to `Bonfire.Common.Enums.filter_empty/2` to determine if `val` is empty and returns `fallback` if so.

## Examples

    iex> ed("non-empty value", "fallback")
    "non-empty value"

    iex> ed("", "fallback")
    "fallback"

    iex> ed(nil, "fallback")
    "fallback"

# `ed`

Extracts a value from a map or other data structure, or returns a fallback if not present or empty.
If additional arguments are provided, it searches for nested data structures, with the last argument always being the fallback.

## Examples

    iex> ed(%{key: "value"}, :key, "fallback")
    "value"

    iex> ed(%{key: nil}, :key, "fallback")
    "fallback"

    iex> ed(%{key: "value"}, :missing_key, "fallback")
    "fallback"

    iex> ed(%{key: %Ecto.Association.NotLoaded{}}, :key, "fallback")
    "fallback"

    iex> ed(%{key: %Ecto.Association.NotLoaded{}}, :key, :nil!)
    ** (RuntimeError) Required value not found for keys :key in object

    iex> ed({:ok, %{key: "value"}}, :key, "fallback")
    "value"

    iex> ed(%{__context__: %{key: "context_value"}}, :key, "fallback")
    "context_value"

    iex> ed(%{a: %{b: "value"}}, :a, :b, "fallback")
    "value"

    iex> ed(%{a: %{b: %Ecto.Association.NotLoaded{}}}, :a, :b, "fallback")
    "fallback"

    iex> ed(%{a: %{b: %Ecto.Association.NotLoaded{}}}, :a, :b, :nil!)
    ** (RuntimeError) Required value not found for keys [:a, :b] in object

    iex> ed(%{a: %{b: %Ecto.Association.NotLoaded{}}}, :a, :b, :c,  :nil!)
    ** (RuntimeError) Required value not found for keys [:a, :b, :c] in object

    iex> ed(%{a: %{b: "value"}}, [:a, :b], "fallback")
    "value"

    iex> ed(%{a: %{b: nil}}, :a, :b, "fallback")
    "fallback"

    An empty list counts as absent, like `nil` and `""`. Callers gate on these with a plain truthiness test, and `[]` is truthy in Elixir, so returning it would have them treat "no recipients" or "no tags" as "some".

    iex> ed(%{a: %{b: []}}, :a, :b, "fallback")
    "fallback"

    iex> ed(%{a: []}, :a, "fallback")
    "fallback"

    iex> ed(%{a: %{b: %{c: "value"}}}, :a, :b, :c, "fallback")
    "value"

    iex> ed(%{a: %{b: %{c: "value"}}}, :a, :b, :c, :d, "fallback")
    "fallback"

    iex> ed(%{a: %{b: %{c: %{d: "value"}}}}, :a, :b, :c, :d, "fallback")
    "value"

    iex> ed(%{a: %{b: %{c: %{d: "value"}}}}, :a, :b, :c, :d, :ed, "fallback")
    "fallback"

    iex> ed(%{a: %{b: %{c: %{d: %{e: "value"}}}}}, :a, :b, :c, :d, :e, "fallback")
    "value"

# `ed`

Returns a value from a nested map, or a fallback if not present.

A key part-way down can hold a list rather than a map — JSON-LD does this constantly, since an
`@graph` or a page describing several entities arrives as an array. Each key is then looked for
in the entries, like `ed/3` does.

## Examples

    iex> ed(%{"a" => %{"b" => "value"}}, "a", "b", "fallback")
    "value"

    iex> ed(%{"a" => %{}}, "a", "b", "fallback")
    "fallback"

    iex> ed(%{"a" => [%{"@type" => "BreadcrumbList"}]}, "a", "image", nil)
    nil

    iex> ed(%{"a" => [%{"@type" => "BreadcrumbList"}, %{"image" => "cover.jpg"}]}, "a", "image", nil)
    "cover.jpg"

# `ed`

Returns a value from a nested map, or a fallback if not present.

Handles a list part-way down, as `ed/4` does.

## Examples

    iex> ed(%{"m" => %{"a" => [%{"@type" => "BreadcrumbList"}]}}, "m", "a", "image", nil)
    nil

    iex> ed(%{"m" => %{"a" => [%{"image" => "cover.jpg"}]}}, "m", "a", "image", nil)
    "cover.jpg"

# `ed`

# `ed`

# `ed`

# `handle_fallback`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
