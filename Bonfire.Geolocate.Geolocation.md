# `Bonfire.Geolocate.Geolocation`
[🔗](https://github.com/bonfire-networks/bonfire_geolocate/blob/main/lib/geolocation.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Geolocate.Geolocation{
  __meta__: Ecto.Schema.Metadata.t(),
  activity: Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil,
  actor: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Actor.t()) | nil,
  alt: float() | nil,
  caretaker: Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil,
  character: Ecto.Schema.has_one(Bonfire.Data.Identity.Character.t()) | nil,
  context: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  context_id: Needle.UID.t() | nil,
  controlled: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t()),
  creator: Ecto.Schema.belongs_to(any()) | nil,
  creator_id: Needle.UID.t() | nil,
  deleted_at: DateTime.t() | nil,
  disabled_at: DateTime.t() | nil,
  feed_publishes: Ecto.Schema.has_many(Bonfire.Data.Social.FeedPublish.t()),
  follower_count: any() | nil,
  geom: Geo.PostGIS.Geometry.t() | nil,
  id: Needle.UID.t() | nil,
  is_disabled: boolean() | nil,
  is_public: boolean() | nil,
  lat: float() | nil,
  long: float() | nil,
  mappable_address: String.t() | nil,
  name: String.t() | nil,
  note: String.t() | nil,
  peered: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil,
  profile: Ecto.Schema.has_one(Bonfire.Data.Social.Profile.t()) | nil,
  published_at: DateTime.t() | nil,
  tagged: Ecto.Schema.has_many(Bonfire.Tag.Tagged.t()),
  tags: Ecto.Schema.many_to_many(Needle.Pointer.t()),
  updated_at: DateTime.t() | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `name` (`String.t() | nil`)
- `geom` (`Geo.PostGIS.Geometry.t() | nil`)
- `alt` (`float() | nil`)
- `mappable_address` (`String.t() | nil`)
- `note` (`String.t() | nil`)
- `lat` (`float() | nil`)
- `long` (`float() | nil`)
- `is_public` (`boolean() | nil`)
- `published_at` (`DateTime.t() | nil`)
- `is_disabled` (`boolean() | nil`)
- `disabled_at` (`DateTime.t() | nil`)
- `deleted_at` (`DateTime.t() | nil`)
- `creator` (`Ecto.Schema.belongs_to(any()) | nil`)
- `creator_id` (`Needle.UID.t() | nil`)
- `context` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `context_id` (`Needle.UID.t() | nil`)
- `follower_count` (`any() | nil`)
- `updated_at` (`DateTime.t() | nil`)
- `activity` (`Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil`)
- `caretaker` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil`)
- `actor` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Actor.t()) | nil`)
- `peered` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil`)
- `profile` (`Ecto.Schema.has_one(Bonfire.Data.Social.Profile.t()) | nil`)
- `character` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Character.t()) | nil`)
- `controlled` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t())`)
- `tagged` (`Ecto.Schema.has_many(Tagged.t())`)
- `tags` (`Ecto.Schema.many_to_many(Needle.Pointer.t())`)
- `feed_publishes` (`Ecto.Schema.has_many(Bonfire.Data.Social.FeedPublish.t())`)

# `create_changeset`

# `delete`

# `follow_filters`

# `get`

# `put`

# `update_changeset`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
