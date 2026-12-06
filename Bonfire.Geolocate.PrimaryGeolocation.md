# `Bonfire.Geolocate.PrimaryGeolocation`
[🔗](https://github.com/bonfire-networks/bonfire_geolocate/blob/main/lib/primary_geolocation.ex#L1)

A mixin for objects (eg profile, post, organisation, event) to define their main location

# `t`

```elixir
@type t() :: %Bonfire.Geolocate.PrimaryGeolocation{
  __meta__: Ecto.Schema.Metadata.t(),
  geolocation: Ecto.Schema.belongs_to(Bonfire.Geolocate.Geolocation.t()) | nil,
  geolocation_id: Needle.UID.t() | nil,
  id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `geolocation` (`Ecto.Schema.belongs_to(Bonfire.Geolocate.Geolocation.t()) | nil`)
- `geolocation_id` (`Needle.UID.t() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
