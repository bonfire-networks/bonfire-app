# `ActivityPub.Queries`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/queries.ex#L5)

Contains queries for Object.

# `query`

```elixir
@type query() :: Ecto.Queryable.t() | ActivityPub.Object.t()
```

# `activity_by_object_ap_id`

# `by_actor`

# `by_id`

```elixir
@spec by_id(query(), String.t()) :: query()
```

# `by_object`

# `by_object_id`

```elixir
@spec by_object_id(query(), String.t() | [String.t()]) :: query()
```

# `by_type`

```elixir
@spec by_type(query(), String.t() | List.t()) :: query()
```

# `ordered`

# `replies`

# `with_joined_object`

# `with_object`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
