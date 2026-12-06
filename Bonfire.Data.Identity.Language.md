# `Bonfire.Data.Identity.Language`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/language.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.Language{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  locale: String.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `locale` (`String.t() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
