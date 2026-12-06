# `Bonfire.Data.Identity.Credential`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/auth_credential.ex#L1)

A Mixin that provides a password for local login.

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.Credential{
  __meta__: Ecto.Schema.Metadata.t(),
  account: Ecto.Schema.belongs_to(Bonfire.Data.Identity.Account.t()) | nil,
  id: Needle.UID.t() | nil,
  password: String.t() | nil,
  password_hash: String.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `password` (`String.t() | nil`)
- `password_hash` (`String.t() | nil`)
- `account` (`Ecto.Schema.belongs_to(Bonfire.Data.Identity.Account.t()) | nil`)

# `changeset`

# `check_password`

# `confirmation_changeset`

# `delete`

# `dummy_check`

# `get`

# `hash_password`

# `hasher_module`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
