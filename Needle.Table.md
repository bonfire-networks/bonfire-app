# `Needle.Table`
[🔗](https://github.com/bonfire-networks/needle/blob/main/lib/table.ex#L1)

One Table to rule them all. A record of a table participating in the
pointers abstraction - mandatory if participating.

# `t`

```elixir
@type t() :: %Needle.Table{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  pointed: any() | nil,
  schema: any() | nil,
  table: String.t() | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `table` (`String.t() | nil`)
- `schema` (`any() | nil`)
- `pointed` (`any() | nil`)

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
