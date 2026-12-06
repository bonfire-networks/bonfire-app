# `EctoSparkles.JSONSerdeData`
[🔗](https://github.com/bonfire-networks/ecto_sparkles/blob/main/lib/json_serde_data.ex#L1)

A custom Ecto type for handling the serialization of arbitrary data types stored as JSON data in the database. Requires the underlying DB field to be a map / JSONB field.

Loading uses `safe_load/1`, which never creates a new atom, struct or module: names are only resolved to atoms and modules that already exist.

# `cast`

# `cast`

Provides custom casting rules for params. Nothing changes here.
We only need to handle deserialization.

# `dump`

Converting the data structure to a JSON binary for storage.

# `embed_as`

# `equal?`

# `load`

Convert the JSON value from the database back to the desired term, see `safe_load/1`.

# `safe_load`

Decodes stored JSON (a binary, or the already decoded JSON) with `JsonSerde`, never creating a new atom, struct or module: names are only resolved to atoms and modules that already exist.

Before `JsonSerde` sees any stored data, every `"__data_type__"` marker in it is checked, and a marker is refused unless decoding it cannot create an atom, a struct or load a module:

- `atom`: refused unless the atom already exists.
- `tuple`, `map_set`: refused unless their values are a list (checked in turn).
- `date`, `date_time`, `naive_date_time`, `time`: refused unless the value parses.
- any other marker: refused unless it names an already existing, loaded struct module and every stored field name is already an existing atom (`JsonSerde` would call `String.to_atom/1` on them).

The markers nested in the values of any of these (tuples, `map_set`, struct fields) are checked too, and a node is refused if anything inside it is.

When nothing is refused, `JsonSerde` decodes the whole data as usual. Otherwise, the data is walked down through plain maps only, and the smallest node reached that holds a refused part (a marked node or a list, as these cannot be half decoded) is dropped. Each dropped node is logged as a warning with its path, the refused marker and its full raw JSON, so it can be restored by hand. `JsonSerde` then decodes the rest in one go, so every other stored key loads normally.

Guarantee: `JsonSerde` only ever sees nodes that passed the check, so loading stored data never creates a new atom, struct or module: names are only resolved to atoms and modules that already exist. What an existing struct module's `new/1` does with the stored fields is up to that module.

Options:

- `keys: :existing_atoms`: after decoding, the keys of every map (at all levels, not the ones in structs) that name an already existing atom are converted to that atom (a name that is, or is without its `Elixir.` prefix, an existing module becomes that module), and all other keys stay strings. Atoms are never created, values are left alone, and only `"__struct__"` keys are dropped (a struct must only come from a marker that passed the check). Lists of `{atom, value}` pairs become maps.

Returns `{:ok, data}`, or `{:error, reason}` if the JSON is invalid, the data is not a plain map holding the refused part, or decoding fails.

# `type`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
