# `PaperTrail.Version`
[🔗](https://github.com/bonfire-networks/paper_trail/blob/main/lib/version.ex#L1)

# `t`

```elixir
@type t() :: %PaperTrail.Version{
  __meta__: term(),
  event: term(),
  id: term(),
  inserted_at: term(),
  item_changes: term(),
  item_id: term(),
  item_type: term(),
  meta: term(),
  origin: term(),
  originator_id: term(),
  user: term()
}
```

# `changeset`

# `count`

Returns the count of all version records in the database

# `count`

# `first`

Returns the first version record in the database by :inserted_at

# `first`

# `last`

Returns the last version record in the database by :inserted_at

# `last`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
