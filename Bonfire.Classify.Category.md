# `Bonfire.Classify.Category`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/category.ex#L2)

# `t`

```elixir
@type t() :: %Bonfire.Classify.Category{
  __meta__: Ecto.Schema.Metadata.t(),
  activity: Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil,
  actor: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Actor.t()) | nil,
  canonical_url: String.t() | nil,
  character: Ecto.Schema.has_one(Bonfire.Data.Identity.Character.t()) | nil,
  controlled: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t()),
  created: Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil,
  creator: Ecto.Schema.has_one(any()) | nil,
  extra_info: Ecto.Schema.has_one(Bonfire.Data.Identity.ExtraInfo.t()) | nil,
  feed_publishes: Ecto.Schema.has_many(Bonfire.Data.Social.FeedPublish.t()),
  id: Needle.UID.t() | nil,
  name: String.t() | nil,
  parent_category: Ecto.Schema.has_one(any()) | nil,
  path: EctoMaterializedPath.UIDs.t() | nil,
  peered: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil,
  profile: Ecto.Schema.has_one(Bonfire.Data.Social.Profile.t()) | nil,
  sensitive: Ecto.Schema.has_one(Bonfire.Data.Social.Sensitive.t()) | nil,
  settings: Ecto.Schema.has_one(Bonfire.Data.Identity.Settings.t()) | nil,
  summary: String.t() | nil,
  tag: Ecto.Schema.has_one(Needle.Pointer.t()) | nil,
  tags: Ecto.Schema.many_to_many(Needle.Pointer.t()),
  tree: Ecto.Schema.has_one(Bonfire.Classify.Tree.t()) | nil,
  type: (:group | :topic | :label) | nil,
  username: String.t() | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `type` (`(:group | :topic | :label) | nil`)
- `tree` (`Ecto.Schema.has_one(Tree.t()) | nil`)
- `path` (`EctoMaterializedPath.UIDs.t() | nil`)
- `parent_category` (`Ecto.Schema.has_one(any()) | nil`)
- `tag` (`Ecto.Schema.has_one(Needle.Pointer.t()) | nil`)
- `name` (`String.t() | nil`)
- `summary` (`String.t() | nil`)
- `canonical_url` (`String.t() | nil`)
- `username` (`String.t() | nil`)
- `activity` (`Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil`)
- `created` (`Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil`)
- `creator` (`Ecto.Schema.has_one(any()) | nil`)
- `actor` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Actor.t()) | nil`)
- `peered` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil`)
- `profile` (`Ecto.Schema.has_one(Bonfire.Data.Social.Profile.t()) | nil`)
- `character` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Character.t()) | nil`)
- `settings` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Settings.t()) | nil`)
- `extra_info` (`Ecto.Schema.has_one(Bonfire.Data.Identity.ExtraInfo.t()) | nil`)
- `sensitive` (`Ecto.Schema.has_one(Bonfire.Data.Social.Sensitive.t()) | nil`)
- `controlled` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t())`)
- `feed_publishes` (`Ecto.Schema.has_many(Bonfire.Data.Social.FeedPublish.t())`)
- `tags` (`Ecto.Schema.many_to_many(Needle.Pointer.t())`)

# `base_create_changeset`

# `create_changeset`

# `delete`

# `follow_filters`

# `get`

# `put`

# `update_changeset`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
