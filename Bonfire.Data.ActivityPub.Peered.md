# `Bonfire.Data.ActivityPub.Peered`
[🔗](https://github.com/bonfire-networks/bonfire_data_activity_pub/blob/main/lib/peered.ex#L1)

Federated actors or objects.

As a mixin its `id` is the object's pointer id.

# `t`

```elixir
@type t() :: %Bonfire.Data.ActivityPub.Peered{
  __meta__: Ecto.Schema.Metadata.t(),
  canonical_uri: String.t() | nil,
  encircles: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Encircle.t()),
  id: Needle.UID.t() | nil,
  peer: Ecto.Schema.belongs_to(Bonfire.Data.ActivityPub.Peer.t()) | nil,
  peer_id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `peer` (`Ecto.Schema.belongs_to(Peer.t()) | nil`)
- `peer_id` (`Needle.UID.t() | nil`)
- `canonical_uri` (`String.t() | nil`)
- `encircles` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Encircle.t())`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
