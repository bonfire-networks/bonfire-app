# `Bonfire.Data.Identity.ExtraInfo`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/extra_info.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.ExtraInfo{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  info: map() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  summary: String.t() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `summary` (`String.t() | nil`)
- `info` (`map() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
