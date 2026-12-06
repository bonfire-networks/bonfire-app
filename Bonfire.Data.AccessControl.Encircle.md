# `Bonfire.Data.AccessControl.Encircle`
[🔗](https://github.com/bonfire-networks/bonfire_data_access_control/blob/main/lib/encircle.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.AccessControl.Encircle{
  __meta__: Ecto.Schema.Metadata.t(),
  circle: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  circle_id: Needle.UID.t() | nil,
  id: Needle.UID.t() | nil,
  peer: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peer.t()) | nil,
  subject: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  subject_id: Needle.UID.t() | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `subject` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `subject_id` (`Needle.UID.t() | nil`)
- `circle` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `circle_id` (`Needle.UID.t() | nil`)
- `peer` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peer.t()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
