# `Bonfire.Data.ActivityPub.Actor`
[🔗](https://github.com/bonfire-networks/bonfire_data_activity_pub/blob/main/lib/actor.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.ActivityPub.Actor{
  __meta__: Ecto.Schema.Metadata.t(),
  character: Ecto.Schema.belongs_to(Bonfire.Data.Identity.Character.t()) | nil,
  controlled: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t()),
  id: Needle.UID.t() | nil,
  peered: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  signing_key: String.t() | nil,
  user: Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `signing_key` (`String.t() | nil`)
- `character` (`Ecto.Schema.belongs_to(Bonfire.Data.Identity.Character.t()) | nil`)
- `user` (`Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil`)
- `peered` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil`)
- `controlled` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t())`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
