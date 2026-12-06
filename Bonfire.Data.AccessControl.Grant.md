# `Bonfire.Data.AccessControl.Grant`
[🔗](https://github.com/bonfire-networks/bonfire_data_access_control/blob/main/lib/grant.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.AccessControl.Grant{
  __meta__: Ecto.Schema.Metadata.t(),
  acl: Ecto.Schema.belongs_to(Bonfire.Data.AccessControl.Acl.t()) | nil,
  acl_id: Needle.UID.t() | nil,
  caretaker: Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil,
  id: Needle.UID.t() | nil,
  subject: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  subject_id: Needle.UID.t() | nil,
  value: boolean() | nil,
  verb: Ecto.Schema.belongs_to(Bonfire.Data.AccessControl.Verb.t()) | nil,
  verb_id: Needle.UID.t() | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `acl` (`Ecto.Schema.belongs_to(Acl.t()) | nil`)
- `acl_id` (`Needle.UID.t() | nil`)
- `subject` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `subject_id` (`Needle.UID.t() | nil`)
- `verb` (`Ecto.Schema.belongs_to(Verb.t()) | nil`)
- `verb_id` (`Needle.UID.t() | nil`)
- `value` (`boolean() | nil`)
- `caretaker` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
