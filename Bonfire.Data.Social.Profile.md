# `Bonfire.Data.Social.Profile`
[🔗](https://github.com/bonfire-networks/bonfire_data_social/blob/main/lib/profile.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Social.Profile{
  __meta__: Ecto.Schema.Metadata.t(),
  controlled: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t()),
  icon: Ecto.Schema.belongs_to(Bonfire.Files.Media.t()) | nil,
  icon_id: Needle.UID.t() | nil,
  id: Needle.UID.t() | nil,
  image: Ecto.Schema.belongs_to(Bonfire.Files.Media.t()) | nil,
  image_id: Needle.UID.t() | nil,
  location: String.t() | nil,
  name: String.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  summary: String.t() | nil,
  user: Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil,
  website: String.t() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `name` (`String.t() | nil`)
- `summary` (`String.t() | nil`)
- `website` (`String.t() | nil`)
- `location` (`String.t() | nil`)
- `user` (`Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil`)
- `icon` (`Ecto.Schema.belongs_to(Bonfire.Files.Media.t()) | nil`)
- `icon_id` (`Needle.UID.t() | nil`)
- `image` (`Ecto.Schema.belongs_to(Bonfire.Files.Media.t()) | nil`)
- `image_id` (`Needle.UID.t() | nil`)
- `controlled` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t())`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
