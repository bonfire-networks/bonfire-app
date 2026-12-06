# `Bonfire.Data.Identity.Settings`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/settings.ex#L1)

A mixin that stores settings (of the instance, account, user, etc) as an Erlang Term (typically a map or keyword list) encoded to binary.

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.Settings{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  json: Bonfire.Data.Identity.SettingsJSONSerdeData.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `json` (`Bonfire.Data.Identity.SettingsJSONSerdeData.t() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
