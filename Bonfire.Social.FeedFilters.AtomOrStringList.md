# `Bonfire.Social.FeedFilters.AtomOrStringList`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/feeds/feed_filters_list_types.ex#L181)

# `cast`

Casts a value to a list of atoms or strings.

## Examples

    iex> Bonfire.Social.FeedFilters.AtomOrStringList.cast([:atom1, :atom2])
    {:ok, [:atom1, :atom2]}
    
    iex> Bonfire.Social.FeedFilters.AtomOrStringList.cast(["string1", "string2"])
    {:ok, [:string1, :string2]}
    
    iex> Bonfire.Social.FeedFilters.AtomOrStringList.cast([%{id: "789"}, :atom3])
    {:ok, ["789", :atom3]}
    
    iex> Bonfire.Social.FeedFilters.AtomOrStringList.cast("single_string")
    {:ok, [:single_string]}
    
    iex> Bonfire.Social.FeedFilters.AtomOrStringList.cast(:single_atom)
    {:ok, [:single_atom]}
    
    iex> Bonfire.Social.FeedFilters.AtomOrStringList.cast(%{id: "object_id"})
    {:ok, ["object_id"]}
    
    iex> Bonfire.Social.FeedFilters.AtomOrStringList.cast([123])
    :error
    
    iex> Bonfire.Social.FeedFilters.AtomOrStringList.cast(123)
    :error

# `dump`

Dumps a list of atoms/strings for database storage.

## Examples

    iex> Bonfire.Social.FeedFilters.AtomOrStringList.dump([:atom, "string"])
    {:ok, ["atom", "string"]}
    
    iex> Bonfire.Social.FeedFilters.AtomOrStringList.dump("not_a_list")
    :error

# `embed_as`

# `equal?`

# `load`

Loads a list of atoms/strings from database storage.

## Examples

    iex> Bonfire.Social.FeedFilters.AtomOrStringList.load(["item1", "existing_atom"])
    {:ok, [:item1, :existing_atom]}
    
    iex> Bonfire.Social.FeedFilters.AtomOrStringList.load("not_a_list")
    :error

Note: Strings that match existing atoms will be converted to atoms.

# `type`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
