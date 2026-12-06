# `Bonfire.Data.Edges.EdgeTotal`
[🔗](https://github.com/bonfire-networks/bonfire_data_edges/blob/main/lib/edge_total.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Edges.EdgeTotal{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  object_count: integer() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  subject_count: integer() | nil,
  table: Ecto.Schema.belongs_to(Needle.Table.t()) | nil,
  table_id: Needle.UID.t() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `subject_count` (`integer() | nil`)
- `object_count` (`integer() | nil`)
- `table` (`Ecto.Schema.belongs_to(Table.t()) | nil`)
- `table_id` (`Needle.UID.t() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
