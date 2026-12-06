# `Bonfire.Poll.Question`
[🔗](https://github.com/bonfire-networks/bonfire_poll/blob/main/lib/schemas/question.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Poll.Question{
  __meta__: Ecto.Schema.Metadata.t(),
  activities: Ecto.Schema.has_many(Bonfire.Data.Social.Activity.t()),
  activity: Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil,
  boost_count: Ecto.Schema.has_one(Bonfire.Data.Edges.EdgeTotal.t()) | nil,
  caretaker: Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil,
  choices: Ecto.Schema.many_to_many(Bonfire.Poll.Choice.t()),
  controlled: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t()),
  created: Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil,
  creator: Ecto.Schema.has_one(any()) | nil,
  direct_replies: Ecto.Schema.has_many(Bonfire.Data.Social.Replied.t()),
  feed_publishes: Ecto.Schema.has_many(Bonfire.Data.Social.FeedPublish.t()),
  files: Ecto.Schema.has_many(Bonfire.Files.t()),
  id: Needle.UID.t() | nil,
  like_count: Ecto.Schema.has_one(Bonfire.Data.Edges.EdgeTotal.t()) | nil,
  media: Ecto.Schema.many_to_many(Bonfire.Files.Media.t()),
  peered: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil,
  post_content: Ecto.Schema.has_one(Bonfire.Data.Social.PostContent.t()) | nil,
  proposal_dates: [DateTime.t()] | nil,
  ranked: Ecto.Schema.has_many(Bonfire.Data.Assort.Ranked.t()),
  replied: Ecto.Schema.has_one(Bonfire.Data.Social.Replied.t()) | nil,
  tagged: Ecto.Schema.has_many(Bonfire.Tag.Tagged.t()),
  tags: Ecto.Schema.many_to_many(Needle.Pointer.t()),
  tree: Ecto.Schema.has_one(Bonfire.Classify.Tree.t()) | nil,
  voting_dates: [DateTime.t()] | nil,
  voting_format: String.t() | nil,
  weighting: integer() | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `proposal_dates` (`list(DateTime.t()) | nil`)
- `voting_dates` (`list(DateTime.t()) | nil`)
- `weighting` (`integer() | nil`)
- `voting_format` (`String.t() | nil`)
- `activities` (`Ecto.Schema.has_many(Bonfire.Data.Social.Activity.t())`)
- `activity` (`Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil`)
- `caretaker` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil`)
- `created` (`Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil`)
- `creator` (`Ecto.Schema.has_one(any()) | nil`)
- `peered` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil`)
- `post_content` (`Ecto.Schema.has_one(Bonfire.Data.Social.PostContent.t()) | nil`)
- `replied` (`Ecto.Schema.has_one(Bonfire.Data.Social.Replied.t()) | nil`)
- `tree` (`Ecto.Schema.has_one(Bonfire.Classify.Tree.t()) | nil`)
- `like_count` (`Ecto.Schema.has_one(Bonfire.Data.Edges.EdgeTotal.t()) | nil`)
- `boost_count` (`Ecto.Schema.has_one(Bonfire.Data.Edges.EdgeTotal.t()) | nil`)
- `controlled` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t())`)
- `tagged` (`Ecto.Schema.has_many(Tagged.t())`)
- `tags` (`Ecto.Schema.many_to_many(Needle.Pointer.t())`)
- `files` (`Ecto.Schema.has_many(Bonfire.Files.t())`)
- `media` (`Ecto.Schema.many_to_many(Bonfire.Files.Media.t())`)
- `feed_publishes` (`Ecto.Schema.has_many(Bonfire.Data.Social.FeedPublish.t())`)
- `ranked` (`Ecto.Schema.has_many(Bonfire.Data.Assort.Ranked.t())`)
- `choices` (`Ecto.Schema.many_to_many(Bonfire.Poll.Choice.t())`)
- `direct_replies` (`Ecto.Schema.has_many(Bonfire.Data.Social.Replied.t())`)

# `changeset`

Build a changeset for a Question. Uses `Needle.Changesets.cast/3` so the
Pointable's `:id` is auto-generated before `put_assoc(:activity, …)` runs;
with `Ecto.Changeset.cast/3` the activity's FK copy fails and the row
never inserts, leaving the poll invisible.

# `delete`

# `get`

# `put`

# `voting_formats`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
