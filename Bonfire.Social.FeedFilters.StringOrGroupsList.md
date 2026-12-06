# `Bonfire.Social.FeedFilters.StringOrGroupsList`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/feeds/feed_filters_list_types.ex#L275)

A list of strings (ids or names), as `Bonfire.Social.FeedFilters.StringList`, which can also hold groups of them: a list of lists. How a filter reads groups is its own: eg. `tags` takes one tag from each group.

# `cast`

Casts a value to a list of strings, or to a list of groups (lists of strings) when any item is a list: an item that is not a list then is a group of its own.

## Examples

    iex> Bonfire.Social.FeedFilters.StringOrGroupsList.cast(["a", "b"])
    {:ok, ["a", "b"]}

    iex> Bonfire.Social.FeedFilters.StringOrGroupsList.cast([["a", "b"], ["c"]])
    {:ok, [["a", "b"], ["c"]]}

    iex> Bonfire.Social.FeedFilters.StringOrGroupsList.cast([["a"], "b"])
    {:ok, [["a"], ["b"]]}

    iex> Bonfire.Social.FeedFilters.StringOrGroupsList.cast([["a", 1]])
    :error

# `dump`

# `embed_as`

# `equal?`

# `load`

# `type`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
