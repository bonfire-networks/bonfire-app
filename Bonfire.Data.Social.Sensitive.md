# `Bonfire.Data.Social.Sensitive`
[🔗](https://github.com/bonfire-networks/bonfire_data_social/blob/main/lib/sensitive.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Social.Sensitive{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  is_sensitive: boolean() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `is_sensitive` (`boolean() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
