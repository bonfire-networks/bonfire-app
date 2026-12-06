# `Bonfire.Data.Identity.AuthSecondFactor`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/auth_second_factor.ex#L1)

A mixin that stores a second factor secret to authenticate an account.

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.AuthSecondFactor{
  __meta__: Ecto.Schema.Metadata.t(),
  code: String.t() | nil,
  id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  secret: binary() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `secret` (`binary() | nil`)
- `code` (`String.t() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

# `valid_totp?`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
