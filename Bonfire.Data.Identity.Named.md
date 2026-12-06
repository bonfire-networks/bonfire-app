# `Bonfire.Data.Identity.Named`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/named.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.Named{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  name: String.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `name` (`String.t() | nil`)

# `changeset`

# `delete`

# `get`

# `normalize_name`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
