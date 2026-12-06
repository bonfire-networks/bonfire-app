# `Bonfire.Data.AccessControl.Stereotyped`
[🔗](https://github.com/bonfire-networks/bonfire_data_access_control/blob/main/lib/stereotyped.ex#L1)

A marker that identifies special context-dependent semantics to the system.

# `t`

```elixir
@type t() :: %Bonfire.Data.AccessControl.Stereotyped{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  named: Ecto.Schema.has_one(Bonfire.Data.Identity.Named.t()) | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  stereotype: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  stereotype_id: Needle.UID.t() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `stereotype` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `stereotype_id` (`Needle.UID.t() | nil`)
- `named` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Named.t()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
