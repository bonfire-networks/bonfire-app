# `Bonfire.Data.Identity.Self`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/self.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.Self{
  __meta__: Ecto.Schema.Metadata.t(),
  admin_acl: Ecto.Schema.belongs_to(Bonfire.Data.AccessControl.Acl.t()) | nil,
  admin_acl_id: Needle.UID.t() | nil,
  id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  self_acl: Ecto.Schema.belongs_to(Bonfire.Data.AccessControl.Acl.t()) | nil,
  self_acl_id: Needle.UID.t() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `self_acl` (`Ecto.Schema.belongs_to(Acl.t()) | nil`)
- `self_acl_id` (`Needle.UID.t() | nil`)
- `admin_acl` (`Ecto.Schema.belongs_to(Acl.t()) | nil`)
- `admin_acl_id` (`Needle.UID.t() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
