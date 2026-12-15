# `Bonfire.Common.Settings.ValueType`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/value_type.ex#L2)

The value types a setting's declaration can name with `type:` (see `Bonfire.Common.Settings.declare_and_get/4`), and the casting and checking that every write of a declared key goes through.

`cast/3` takes the value as it arrives (a form sends text, code sends terms) and returns it as it is stored, or why it can't be:

  * `:boolean` - `true`/`false`, or the texts `"true"`, `"on"`, `"1"`, `"yes"` and their opposites (`Bonfire.Common.Types.maybe_to_boolean/1`)
  * `:integer` - an integer, or a text that is one; `min:` and `max:` bound it
  * `:float` - a number (stored as a float), or a text that is one in the form `Float.parse/1` reads (`"1.5"`, `"2"`, `"1e3"`; a decimal comma, a thousands separator, `"NaN"` and `"Infinity"` are refused); `min:` and `max:` bound it. An ordinary binary float, so it carries no exact decimal precision and nothing is rounded to a number of places: for money or an exact decimal, use `:string` and parse it where it is read, and for a count, use `:integer`
  * `:string`, `:text` - a text (an atom or a number is turned into its text); `max:` bounds its length
  * `:markdown` - a text written in Markdown, checked as `:text`
  * `{:enum, values}` - one of `values`, stored exactly as declared: a string enum stores strings and an atom enum atoms, whichever form the value arrives in
  * `{:enum_from, keys}` - one of the values listed in the app config at `keys` when the value is written (eg. `{:enum_from, [:ui, :font_families]}`), checked as `{:enum, values}`
  * `{:enum_from_fun, {module, fun}}` - an option of `module.fun(context)`, a list of `{value, label}` worked out for whoever views the setting (eg. the groups they can see). A write (or boot) has no viewer to ask, so only the shape is checked: a text, stored trimmed, or with `stored_as: :atom` the existing atom of that text, never a new one
  * `:atom` - an atom, or a text naming an atom that exists
  * `:domain` - a domain name, stored trimmed, lowercased and without a leading `@` (`Bonfire.Common.Text.normalize_domain/1`), so a comparison with a domain normalised the same way matches however it was typed; a `{:list, :domain}` drops items left empty and repeats
  * `{:ordered_subset, options}` - some of `options`, in the order given: a list of them as texts (stored as texts, repeats dropped), where `options` is a list of values, checked here, or `{module, fun}` as for `{:enum_from_fun, {module, fun}}` (`module.fun(context)`, a list of `{value, label}`), of which only the shape is checked on a write. The settings page shows it as a "Shown, in order" list and a "Hidden" one (what is not in the value). A write replaces the list, so an option that is added to the options later is hidden for whoever saved a list before. An empty list shows nothing
  * `{:list, type}` - a list (or a form's `%{"0" => ..., "1" => ...}`) of values of `type`; `max:` bounds its length. A list replaces what is stored rather than merging into it
  * `:link` - a `%{name: label, url: address}` with a label, going to a safe address (`Bonfire.Common.URIs.safe_link?/1`)
  * `:url` - an address alone, a web address or a page of this instance (`Bonfire.Common.URIs.safe_link?/1`), stored trimmed
  * `:image` - the address of an image: a web address or a path of this instance (`Bonfire.Common.URIs.safe_link?/1`), as an upload stores it
  * `:map` - a map

`nil` (how a key is removed) and `""` (how a form unsets a key) always pass.

Modelled on `Bonfire.Common.InstanceTuning`'s typed knobs (`normalize_typed/2`), which return `nil` for a value they refuse; here the reason comes back instead, so a write can say what was refused.

# `cast`

Casts `value` to `type`, checking the `min:` and `max:` of the declaration (`opts`), returning `{:ok, value}` or `{:error, reason}`. An unknown type lets the value through as it is (the registry warns about the declaration).

# `known?`

Whether `type` is a value type this module knows.

# `replaces?`

Whether a value of `type` replaces what is stored rather than being merged into it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
