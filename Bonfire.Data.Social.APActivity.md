# `Bonfire.Data.Social.APActivity`
[🔗](https://github.com/bonfire-networks/bonfire_data_social/blob/main/lib/ap_activity.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Social.APActivity{
  __meta__: Ecto.Schema.Metadata.t(),
  activity: Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil,
  caretaker: Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil,
  character: Ecto.Schema.has_one(Bonfire.Data.Identity.Character.t()) | nil,
  controlled: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t()),
  created: Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil,
  creator: Ecto.Schema.has_one(any()) | nil,
  feed_publishes: Ecto.Schema.has_many(Bonfire.Data.Social.FeedPublish.t()),
  files: Ecto.Schema.has_many(Bonfire.Files.t()),
  id: Needle.UID.t() | nil,
  json: map() | nil,
  media: Ecto.Schema.many_to_many(Bonfire.Files.Media.t()),
  peered: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil,
  post_content: Ecto.Schema.has_one(Bonfire.Data.Social.PostContent.t()) | nil,
  profile: Ecto.Schema.has_one(Bonfire.Data.Social.Profile.t()) | nil,
  tagged: Ecto.Schema.has_many(Bonfire.Tag.Tagged.t()),
  tags: Ecto.Schema.many_to_many(Needle.Pointer.t()),
  tree: Ecto.Schema.has_one(Bonfire.Classify.Tree.t()) | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `json` (`map() | nil`)
- `created` (`Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil`)
- `creator` (`Ecto.Schema.has_one(any()) | nil`)
- `peered` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil`)
- `activity` (`Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil`)
- `caretaker` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil`)
- `controlled` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t())`)
- `files` (`Ecto.Schema.has_many(Bonfire.Files.t())`)
- `media` (`Ecto.Schema.many_to_many(Bonfire.Files.Media.t())`)
- `tagged` (`Ecto.Schema.has_many(Tagged.t())`)
- `tags` (`Ecto.Schema.many_to_many(Needle.Pointer.t())`)
- `profile` (`Ecto.Schema.has_one(Bonfire.Data.Social.Profile.t()) | nil`)
- `character` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Character.t()) | nil`)
- `post_content` (`Ecto.Schema.has_one(Bonfire.Data.Social.PostContent.t()) | nil`)
- `feed_publishes` (`Ecto.Schema.has_many(Bonfire.Data.Social.FeedPublish.t())`)
- `tree` (`Ecto.Schema.has_one(Bonfire.Classify.Tree.t()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
