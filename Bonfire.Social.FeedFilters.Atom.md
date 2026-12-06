# `Bonfire.Social.FeedFilters.Atom`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/feeds/feed_filters_list_types.ex#L2)

Custom Type to support `:atom` fields in Ecto schemas.

## Example

    defmodule Post do
      use Ecto.Schema
      
      schema "posts" do
        field :atom_field, Ecto.Atom
      end
    end

# `cast`

Casts a value to an atom.

## Examples

    iex> Bonfire.Social.FeedFilters.Atom.cast(:my_atom)
    {:ok, :my_atom}

    iex> Bonfire.Social.FeedFilters.Atom.cast("existing_atom")
    {:ok, :existing_atom}
    
    iex> Bonfire.Social.FeedFilters.Atom.cast("a_non_existing_atom")
    :error
    
    iex> Bonfire.Social.FeedFilters.Atom.cast(123)
    :error

Note: The "existing_atom" test will pass because :existing_atom is already used in this file.

# `load`

Loads an atom from database storage (stored as string).

## Examples

    iex> Bonfire.Social.FeedFilters.Atom.load("existing_atom")
    {:ok, :existing_atom}
    
    iex> Bonfire.Social.FeedFilters.Atom.load("another_non_existing_atom")
    :error
    
    iex> Bonfire.Social.FeedFilters.Atom.load(123)
    :error

Note: The "existing_atom" test will pass because :existing_atom is already used in this file.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
