# `Bonfire.Data.AccessControl.InstanceAdmin`
[🔗](https://github.com/bonfire-networks/bonfire_data_access_control/blob/main/lib/instance_admin.ex#L1)

A mixin for superpowers

# `t`

```elixir
@type t() :: %Bonfire.Data.AccessControl.InstanceAdmin{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  is_instance_admin: boolean() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  user: Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil,
  user_id: Needle.UID.t() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `is_instance_admin` (`boolean() | nil`)
- `user` (`Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil`)
- `user_id` (`Needle.UID.t() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
