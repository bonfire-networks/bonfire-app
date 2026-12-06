# `Bonfire.Notify.Data.Bell`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/data/bell.ex#L1)

A bell someone rang on a person, a group or a thread: "notify me about what happens there".

Stored the way a request is (`Bonfire.Data.Social.Request`): this row says it is a bell, and the `Edge` sharing its id says whose it is (the subject, who enabled it) and on what (the object). A plain bell carries this schema's own `table_id` on its edge, and what it covers comes from its object: new posts for a person or group, replies for a thread root. A later kind of bell (a person's boosts, say) would carry that verb in the edge's `table_id` instead, beside the plain one.

No fields yet. It is a pointable rather than a virtual schema so that per-bell choices (which channels, say) can be added as a column later.

# `t`

```elixir
@type t() :: %Bonfire.Notify.Data.Bell{
  __meta__: Ecto.Schema.Metadata.t(),
  edge: Ecto.Schema.has_one(Bonfire.Data.Edges.Edge.t()) | nil,
  id: Needle.UID.t() | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `edge` (`Ecto.Schema.has_one(Edge.t()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
