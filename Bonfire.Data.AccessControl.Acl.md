# `Bonfire.Data.AccessControl.Acl`
[🔗](https://github.com/bonfire-networks/bonfire_data_access_control/blob/main/lib/acl.ex#L1)

Conceptually, a complete list of all permissions for everybody.
In practice, it's a partial specification, and anything not
explicitly granted is assumed to be denied.

Can be reused to secure multiple objects, thus exists independently
of any object.

# `t`

```elixir
@type t() :: %Bonfire.Data.AccessControl.Acl{
  __meta__: Ecto.Schema.Metadata.t(),
  caretaker: Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil,
  controlled: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t()),
  controlled_count: integer() | nil,
  extra_info: Ecto.Schema.has_one(Bonfire.Data.Identity.ExtraInfo.t()) | nil,
  grants: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Grant.t()),
  grants_count: integer() | nil,
  id: Needle.UID.t() | nil,
  named: Ecto.Schema.has_one(Bonfire.Data.Identity.Named.t()) | nil,
  stereotyped:
    Ecto.Schema.has_one(Bonfire.Data.AccessControl.Stereotyped.t()) | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `grants` (`Ecto.Schema.has_many(Grant.t())`)
- `controlled` (`Ecto.Schema.has_many(Controlled.t())`)
- `stereotyped` (`Ecto.Schema.has_one(Stereotyped.t()) | nil`)
- `grants_count` (`integer() | nil`)
- `controlled_count` (`integer() | nil`)
- `caretaker` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil`)
- `named` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Named.t()) | nil`)
- `extra_info` (`Ecto.Schema.has_one(Bonfire.Data.Identity.ExtraInfo.t()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
