# `Bonfire.Common.Settings.OrderedSubset`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/ordered_subset.ex#L1)

Works out what an `{:ordered_subset, options}` setting (see `Bonfire.Common.Settings.ValueType`) shows: which of the options, in what order, when some options are fixed.

A fixed option is always shown and keeps its place among the options, whatever list a member saves: the saved list holds only the options that can move, and each fixed one is put back at its index among the options.

# `arrange`

The ids shown, in order, as texts.

`saved` is the stored list (`nil` when none is stored, which shows every option), `all` the ids of the options in their declared order, `fixed` the ids of the fixed options. A saved id that is no option, or is fixed, is dropped, and an option not in `saved` is hidden (so one added after a list was saved stays hidden until it is shown). A fixed option sits at its index in `all`, or last when that is past the end of what is shown.

    iex> arrange(["c", "b"], ["a", "b", "c", "d"], ["a"])
    ["a", "c", "b"]

    iex> arrange(nil, ["a", "b", "c"], ["b"])
    ["a", "b", "c"]

    iex> arrange([], ["a", "b"], ["a"])
    ["a"]

---

*Consult [api-reference.md](api-reference.md) for complete listing*
