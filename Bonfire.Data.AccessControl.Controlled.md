# `Bonfire.Data.AccessControl.Controlled`
[🔗](https://github.com/bonfire-networks/bonfire_data_access_control/blob/main/lib/controlled.ex#L1)

An object is linked to one or more `Acl`s by the `Controlled` multimixin, which pairs an object ID with an ACL ID. Because it is a multimixin, a given object can have multiple ACLs applied. In the case of overlap, permissions are combined with `false` being prioritised.

# `t`

```elixir
@type t() :: %Bonfire.Data.AccessControl.Controlled{
  __meta__: Ecto.Schema.Metadata.t(),
  acl: Ecto.Schema.belongs_to(Bonfire.Data.AccessControl.Acl.t()) | nil,
  acl_id: Needle.UID.t() | nil,
  id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `acl` (`Ecto.Schema.belongs_to(Acl.t()) | nil`)
- `acl_id` (`Needle.UID.t() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
