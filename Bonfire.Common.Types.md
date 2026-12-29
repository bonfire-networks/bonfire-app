# `Bonfire.Common.Types`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/types.ex#L1)

Helpers for handling the type of objects (structs and more)

# `all_object_type_names`

Outputs the names of all object types for the purpose of adding to the localisation strings (as long as the output is piped through to `Bonfire.Common.Localise.Gettext.localise_strings/1` at compile time)

    > all_object_type_names()
    ["user", "Delete this user", "post", "Delete this post", ...]

Names are downcased to match the msgid `object_type_display/1` actually looks up.

# `all_object_type_names_by_owner`

The same names as `all_object_type_names/0`, grouped by the module whose extension owns each type.

Emission uses this to make one `localise_strings/3` call per owner, so "post" is extracted into `bonfire_posts` rather than everything landing in `bonfire_common`. `object_type_display/1` derives the same owner when looking a name up, and the two must agree or the lookup silently misses.

# `defines_struct?`

Takes an object or module name and checks if it defines a struct.

## Examples
    iex> defines_struct?(Needle.Pointer)
    true

    iex> defines_struct?(%{__struct__: Bonfire.Common})
    true

    iex> defines_struct?(%{some_key: "some_value"})
    false

# `is_numeric`

Takes a value and returns true if it's a number or can be converted to a float.

## Examples
    iex> is_numeric(123)
    true

    iex> is_numeric("123.45")
    true

    iex> is_numeric("abc")
    false

# `is_uid?`

Takes a string and returns true if it is a valid UUID or ULID.

## Examples
    iex> is_uid?("01J3MQ2Q4RVB1WTE3KT1D8ZNX1")
    true

    iex> is_uid?("550e8400-e29b-41d4-a716-446655440000")
    true

    iex> is_uid?("invalid_id")
    false

# `is_ulid?`

# `maybe_clamp`

Clamps a number between `lo` and `hi`; nil values pass through.

## Examples
    iex> maybe_clamp(5, 1, 10)
    5

    iex> maybe_clamp(0, 1, 10)
    1

    iex> maybe_clamp(99, 1, 10)
    10

    iex> maybe_clamp(nil, 1, 10)
    nil

# `maybe_convert_ulids`

Takes a map or list of maps, and if the value of a key in the map is a ULID, it replaces it with the corresponding Crockford Base32 encoded string.

## Examples
    iex> maybe_convert_ulids(%{key: "01FJ4ZZZ8P5RMZMM00XDDDF8"})
    %{key: "01FJ4ZZZ8P5RMZMM00XDDDF8"}

    iex> maybe_convert_ulids([%{key: "01FJ4ZZZ8P5RMZMM00XDDDF8"}])
    [%{key: "01FJ4ZZZ8P5RMZMM00XDDDF8"}]

# `maybe_to_atom`

Takes a string and returns an atom if it can be converted to one, else returns the input itself.

## Examples
    iex> maybe_to_atom("atom_name")
    :atom_name

    iex> maybe_to_atom("def_non_existing_atom")
    "def_non_existing_atom"

# `maybe_to_atom!`

Takes a string or an atom and returns an atom if it is one or can be converted to one, else returns nil.

## Examples
    iex> maybe_to_atom!("atom_name")
    :atom_name

    iex> maybe_to_atom!("def_non_existing_atom")
    nil

# `maybe_to_atom_or_module`

Takes a string or atom and attempts to convert it to an atom or module, depending on the flags.

## Examples
    
    iex> maybe_to_atom_or_module("Enum", false, true)
    Enum

    iex> maybe_to_atom_or_module(:some_atom, false, true)
    :some_atom

    iex> maybe_to_atom_or_module("def_non_existing_atom", false)
    nil

Never creates an atom: `true` as second argument only leaves out modules that are disabled. When a new atom is really needed, see `naughty_to_atom!/1`.

    iex> maybe_to_atom_or_module("def_non_existing_atom", true)
    "def_non_existing_atom"

# `maybe_to_boolean`

Coerces common boolean representations to `true`/`false`, or nil when unrecognisable.

## Examples
    iex> maybe_to_boolean("on")
    true

    iex> maybe_to_boolean("false")
    false

    iex> maybe_to_boolean(1)
    true

    iex> maybe_to_boolean("junk")
    nil

# `maybe_to_float`

Converts a value to a floating-point number if possible. If the value cannot be converted to a float, it returns a fallback value (which defaults to 0 if not provided).

## Examples
    iex> maybe_to_float(123)
    123.0

    iex> maybe_to_float("123.45")
    123.45

    iex> maybe_to_float("abc", 0.0)
    0.0

    iex> maybe_to_float(%{}, 0.0)
    0.0

# `maybe_to_integer`

Converts a value to an integer if possible. If the value is not an integer, it attempts to convert it to a float and then rounds it to the nearest integer. Otherwise it returns a fallback value (which defaults to 0 if not provided).

## Examples
    iex> maybe_to_integer(123.45)
    123

    iex> maybe_to_integer("123")
    123

    iex> maybe_to_integer("abc", 0)
    0

    # what Postgres gives for a SUM
    iex> maybe_to_integer(Decimal.new("41.6"))
    42

# `maybe_to_module`

Takes a string and returns the corresponding Elixir module if it exists and is not disabled in the app.

## Examples
    iex> maybe_to_module("Enum")
    Enum

    iex> maybe_to_module("NonExistentModule")
    nil

# `maybe_to_pos_integer`

Returns the value as a positive integer (> 0), or `nil` if it isn't one.

## Examples
    iex> maybe_to_pos_integer(3)
    3

    iex> maybe_to_pos_integer("5")
    5

    iex> maybe_to_pos_integer(0)
    nil

    iex> maybe_to_pos_integer("nope")
    nil

# `maybe_to_snake_atom`

Takes a string as input, converts it to snake_case, and converts it to an atom if such an atom exists, otherwise returns nil.

## Examples
    iex> maybe_to_snake_atom("SomeString")
    :some_string

    iex> maybe_to_snake_atom("DefNonExistingAtom")
    nil

# `maybe_to_string`

Handles multiple cases where the input value is of a different type (atom, list, tuple, etc.) and returns a string representation of it.

## Examples
    iex> maybe_to_string(:some_atom)
    "some_atom"

    iex> maybe_to_string([1, 2, 3])
    "1, 2, 3"

    iex> maybe_to_string({:a, :tuple})
    "a: tuple"

    iex> maybe_to_string([a: 1, b: 2])
    "a: 1, b: 2" 

    iex> maybe_to_string([a: 1, b: %{}])
    "a: 1, b: "

# `module_to_human_readable`

Takes a module name (as a string or an atom) and converts it to a human-readable string. 

It removes the `Elixir.` prefix (if it exists) and any other prefixes (e.g., `Bonfire.Common.`) and converts the final part of the module name to a string in title case (e.g., `Types`).

## Examples
    iex> module_to_human_readable("Elixir.Bonfire.Common.Types")
    "Types"

    iex> module_to_human_readable(Bonfire.Common.Types)
    "Types"

# `module_to_str`

Takes a module atom and converts it to a string, or a string and removes the `Elixir.` prefix if it exists.

## Examples
    iex> module_to_str(SomeModule)
    "SomeModule"

    iex> module_to_str(Elixir.SomeModule)
    "SomeModule"

# `naughty_to_atom!`

Turns a string into an atom, creating it if it doesn't exist yet: silently while compiling (eg. in a macro), or in a Mix task. Otherwise it is an `Untangle.err/2`, which raises in tests and is logged as an error in prod.

The only place that creates atoms, in tests too. Atoms are never freed, so avoid this at runtime, and never use it with anything user generated or coming from an HTTP request or socket: see `maybe_to_atom/1` instead. `just lint-bugs` reports calls outside of tests and Mix tasks. For the keys of a map or list, see `Bonfire.Common.Enums.naughty_to_atoms!/2`.

## Examples
    iex> naughty_to_atom!("atom_name")
    :atom_name

# `object_type`

Takes an object, module name, or string, and returns the type of the object.

The function uses various patterns to match different object types (such as associations, Pointables, edges/verbs, etc.). If none of the patterns match, the function returns nil.

## Examples
    iex> object_type(%Ecto.Association.NotLoaded{})
    nil

    > object_type(%{table_id: "601NTERTAB1EF0RA11TAB1ES00"})
    Needle.Table

    iex> object_type(%{pointer_id: "User"})
    Bonfire.Data.Identity.User

    iex> object_type("User")
    Bonfire.Data.Identity.User

    iex> object_type(:some_atom)
    :some_atom

    iex> object_type("&group@example.local")
    :group

    iex> object_type("!group@example.local")
    :group

# `object_type_display`

Outputs a human-readable representation of an object type.

## Examples
    iex> object_type_display(:user)
    "user"

    > object_type_display(%Bonfire.Data.Social.APActivity{})
    "apactivity"

# `object_type_owner`

The module whose extension owns an object type, used to pick its gettext domain.

Resolves through the schema's context module, since that is what lives in the feature extension (`Bonfire.Posts` for `Bonfire.Data.Social.Post`), and falls back to the schema itself where nothing names it. Returns nil for anything that is not a known schema, in which case callers fall back to `Bonfire.Common.Types`, keeping emission and lookup in step.

# `object_type_schema`

The schema module of an object, for callers that match the result against schemas (eg. `when type in [Bonfire.Classify.Category, …]`, a context module lookup, a query): unlike `object_type/2`, which gives `:group` for a group (and for any category pointer, topics included), this always gives `Bonfire.Classify.Category`.

## Examples

    iex> object_type_schema(%Bonfire.Classify.Category{type: :group})
    Bonfire.Classify.Category

# `partition_uids`

Takes an object or list of objects and returns a tuple containing:
1. A list of valid ULIDs extracted from the objects
2. A list of non-ULID values that couldn't be converted (optionally processed through a function)

This is useful when you need to process UIDs and non-UIDs differently in a mixed list.

## Examples

    iex> partition_uids(["01J3MNBPD0VX96MFY9B15BCHYP", "not_a_uid", %{id: "01J3MQ2Q4RVB1WTE3KT1D8ZNX1"}, :something_else])
    {["01J3MNBPD0VX96MFY9B15BCHYP", "01J3MQ2Q4RVB1WTE3KT1D8ZNX1"], ["not_a_uid", :something_else]}

    iex> partition_uids(%{pointer_id: "01J3MNBPD0VX96MFY9B15BCHYP"})
    {["01J3MNBPD0VX96MFY9B15BCHYP"], []}

    iex> partition_uids("not_a_uid")
    {[], ["not_a_uid"]}

    iex> partition_uids(["01J3MNBPD0VX96MFY9B15BCHYP", "not_a_uid"], prepare_non_uid_fun: &String.upcase/1)
    {["01J3MNBPD0VX96MFY9B15BCHYP"], ["NOT_A_UID"]}
    
    iex> partition_uids([])
    {[], []}

# `sanitise_name`

Used for mapping schema types to user-friendly names. Given a string representing a schema type name, returns a sanitised version of it, or nil for object types (or mixins) that shouldn't be displayed.

## Examples
    iex> sanitise_name("Apactivity")
    "Federated Object"

    iex> sanitise_name("Settings")
    "Setting"

    iex> sanitise_name("Created")
    nil

# `table_id`

Given a schema module, returns its table ID (i.e. Pointable ULID).

## Examples
    > table_id(Bonfire.Data.Social.APActivity)
    "30NF1REAPACTTAB1ENVMBER0NE"

# `table_type`

Given an object or module name, returns its respective table table ID (i.e. Pointable ULID).

## Examples
    > table_type(%Bonfire.Data.Social.APActivity{})
    "30NF1REAPACTTAB1ENVMBER0NE"
    
    iex> table_type(%Needle.Pointer{table_id: "30NF1REAPACTTAB1ENVMBER0NE"})
    "30NF1REAPACTTAB1ENVMBER0NE"

    > table_type(Bonfire.Data.Social.APActivity)
    "30NF1REAPACTTAB1ENVMBER0NE"

# `table_types`

Given a list of schema types, returns a list of their respective table types. Filters out any empty values. 

    > table_types([%Needle.Pointer{table_id: "30NF1REAPACTTAB1ENVMBER0NE"}, %Bonfire.Data.Social.APActivity{}])
    ["30NF1REAPACTTAB1ENVMBER0NE"]

    Given a single schema type, it returns its respective table type.

    > table_types(Bonfire.Data.Social.APActivity)
    ["30NF1REAPACTTAB1ENVMBER0NE"]

# `to_string_or_inspect`

# `typeof`

Takes an object and returns its data type as a module name or atom.

## Examples

    iex> typeof(%{__struct__: Ecto.Schema})
    Ecto.Schema

    iex> typeof(%{__context__: nil, __changed__: nil})
    :assigns

    iex> typeof(nil)
    :empty

    iex> typeof(false)
    :boolean

    iex> typeof(%Ecto.Changeset{})
    Ecto.Changeset

    iex> typeof([1, 2])
    List

    iex> typeof([a: 1, b: 2])
    Keyword

    iex> typeof([])
    :empty

    iex> typeof("string")
    String

    iex> typeof(:atom)
    Atom

    iex> typeof(123)
    Integer

    iex> typeof(%{id: 1})
    Map

    iex> typeof(%{})
    :empty

    iex> typeof(3.14)
    Float

    iex> typeof({:ok, 42})
    Tuple

    iex> typeof(fn -> :ok end)
    Function

    iex> typeof(self())
    Process

    iex> typeof(Port.open({:spawn, "cat"}, [:binary]))
    Port

    iex> typeof(make_ref())
    :reference

    iex> typeof(%{__struct__: Bonfire.Classify.Category})
    Bonfire.Classify.Category

# `uid`

Takes an object and returns a single ULID (Universally Unique Lexicographically Sortable Identifier) ID(s) if present in the object.

## Examples

    iex> uid(%{pointer_id: "01J3MNBPD0VX96MFY9B15BCHYP"})
    "01J3MNBPD0VX96MFY9B15BCHYP"

    iex> uid(%{pointer: %{id: "01J3MNBPD0VX96MFY9B15BCHYP"}})
    "01J3MNBPD0VX96MFY9B15BCHYP"

    iex> uid(%{id: "01J3MNBPD0VX96MFY9B15BCHYP"})
    "01J3MNBPD0VX96MFY9B15BCHYP"
    
    iex> uid("01J3MNBPD0VX96MFY9B15BCHYP")
    "01J3MNBPD0VX96MFY9B15BCHYP"

    > uid(["01J3MNBPD0VX96MFY9B15BCHYP", "01J3MQ2Q4RVB1WTE3KT1D8ZNX1"])
    # ** (ArgumentError) Expected an ID (ULID or UUID) or an object or list containing a single one, but got several

    iex> uid("invalid_id")
    nil

    iex> uid("invalid_id", :fallback)
    :fallback

# `uid!`

Takes an object and returns the ULID (Universally Unique Lexicographically Sortable Identifier) ID if present in the object. Throws an error if a ULID ID is not present.

## Examples

    iex> uid!(%{pointer_id: "01J3MNBPD0VX96MFY9B15BCHYP"})
    "01J3MNBPD0VX96MFY9B15BCHYP"

    iex> uid!("invalid_id")
    ** (RuntimeError) Expected an object or ID (ULID)

# `uid_or_uids`

# `uids`

Takes an object or list of objects and returns a list of ULIDs (Universally Unique Lexicographically Sortable Identifier) ID(s) if present.

## Examples

    iex> uids(%{pointer_id: "01J3MNBPD0VX96MFY9B15BCHYP"})
    ["01J3MNBPD0VX96MFY9B15BCHYP"]

    iex> uids(%{pointer: %{id: "01J3MNBPD0VX96MFY9B15BCHYP"}})
    ["01J3MNBPD0VX96MFY9B15BCHYP"]

    iex> uids([%{id: "01J3MNBPD0VX96MFY9B15BCHYP"}])
    ["01J3MNBPD0VX96MFY9B15BCHYP"]
    
    iex> uids("01J3MNBPD0VX96MFY9B15BCHYP")
    ["01J3MNBPD0VX96MFY9B15BCHYP"]

    iex> uids(["01J3MNBPD0VX96MFY9B15BCHYP", "01J3MQ2Q4RVB1WTE3KT1D8ZNX1"])
    ["01J3MNBPD0VX96MFY9B15BCHYP", "01J3MQ2Q4RVB1WTE3KT1D8ZNX1"]

    iex> uids("invalid_id")
    []

# `uids_or`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
