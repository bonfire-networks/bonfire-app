# `Bonfire.Data.Identity.Accounted`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/accounted.ex#L1)

A mixin for an account ID, indicating ownership

Primarily used for Users.

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.Accounted{
  __meta__: Ecto.Schema.Metadata.t(),
  account: Ecto.Schema.belongs_to(Bonfire.Data.Identity.Account.t()) | nil,
  account_id: Needle.UID.t() | nil,
  id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  user: Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `account` (`Ecto.Schema.belongs_to(Account.t()) | nil`)
- `account_id` (`Needle.UID.t() | nil`)
- `user` (`Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
