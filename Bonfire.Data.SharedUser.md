# `Bonfire.Data.SharedUser`
[🔗](https://github.com/bonfire-networks/bonfire_data_shared_user/blob/main/lib/shared_user.ex#L1)

A mixin for shared user personas (which multiple accounts can use)

# `t`

```elixir
@type t() :: %Bonfire.Data.SharedUser{
  __meta__: Ecto.Schema.Metadata.t(),
  caretaker_accounts:
    Ecto.Schema.many_to_many(Bonfire.Data.Identity.Account.t()),
  caretaker_users: Ecto.Schema.many_to_many(Bonfire.Data.Identity.User.t()),
  id: Needle.UID.t() | nil,
  label: String.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  user: Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `label` (`String.t() | nil`)
- `user` (`Ecto.Schema.belongs_to(User.t()) | nil`)
- `caretaker_accounts` (`Ecto.Schema.many_to_many(Account.t())`)
- `caretaker_users` (`Ecto.Schema.many_to_many(User.t())`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
