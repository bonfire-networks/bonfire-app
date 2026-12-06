# `Bonfire.Data.Social.Created`
[🔗](https://github.com/bonfire-networks/bonfire_data_social/blob/main/lib/created.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Social.Created{
  __meta__: Ecto.Schema.Metadata.t(),
  creator: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  creator_character:
    Ecto.Schema.belongs_to(Bonfire.Data.Identity.Character.t()) | nil,
  creator_id: Needle.UID.t() | nil,
  creator_profile:
    Ecto.Schema.belongs_to(Bonfire.Data.Social.Profile.t()) | nil,
  creator_user: Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil,
  id: Needle.UID.t() | nil,
  peered: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  post: Ecto.Schema.has_one(Bonfire.Data.Social.Post.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `creator` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `creator_id` (`Needle.UID.t() | nil`)
- `creator_user` (`Ecto.Schema.belongs_to(Bonfire.Data.Identity.User.t()) | nil`)
- `creator_character` (`Ecto.Schema.belongs_to(Bonfire.Data.Identity.Character.t()) | nil`)
- `creator_profile` (`Ecto.Schema.belongs_to(Bonfire.Data.Social.Profile.t()) | nil`)
- `peered` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil`)
- `post` (`Ecto.Schema.has_one(Bonfire.Data.Social.Post.t()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
