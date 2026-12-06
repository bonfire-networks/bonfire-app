# `Bonfire.Data.Social.FeedPublish`
[🔗](https://github.com/bonfire-networks/bonfire_data_social/blob/main/lib/feed_publish.ex#L1)

A multimixin for an activity/object appearing in a feed.

A quite interesting thing about this model is that `feed` references `Pointer`, so it isn't only things of type `Feed` that it can appear in, they are just an obvious choice.

# `t`

```elixir
@type t() :: %Bonfire.Data.Social.FeedPublish{
  __meta__: Ecto.Schema.Metadata.t(),
  activity: Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil,
  dummy: any() | nil,
  feed: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  feed_id: Needle.UID.t() | nil,
  id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `feed` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `feed_id` (`Needle.UID.t() | nil`)
- `dummy` (`any() | nil`)
- `activity` (`Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
