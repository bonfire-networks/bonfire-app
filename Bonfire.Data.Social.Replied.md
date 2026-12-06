# `Bonfire.Data.Social.Replied`
[🔗](https://github.com/bonfire-networks/bonfire_data_social/blob/main/lib/replied.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Social.Replied{
  __meta__: Ecto.Schema.Metadata.t(),
  activities: Ecto.Schema.has_many(Bonfire.Data.Social.Activity.t()),
  activity: Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil,
  boost_count: Ecto.Schema.has_one(Bonfire.Data.Edges.EdgeTotal.t()) | nil,
  controlled: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t()),
  direct_replies: Ecto.Schema.has_many(t()),
  direct_replies_count: integer() | nil,
  id: Needle.UID.t() | nil,
  like_count: Ecto.Schema.has_one(Bonfire.Data.Edges.EdgeTotal.t()) | nil,
  nested_replies_count: integer() | nil,
  path: EctoMaterializedPath.UIDs.t() | nil,
  path_sorter: any() | nil,
  pinned: Ecto.Schema.has_one(Bonfire.Data.Edges.Edge.t()) | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  post: Ecto.Schema.belongs_to(Bonfire.Data.Social.Post.t()) | nil,
  post_content:
    Ecto.Schema.belongs_to(Bonfire.Data.Social.PostContent.t()) | nil,
  reply_to: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  reply_to_created: Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil,
  reply_to_id: Needle.UID.t() | nil,
  reply_to_post: Ecto.Schema.has_one(Bonfire.Data.Social.Post.t()) | nil,
  reply_to_post_content:
    Ecto.Schema.has_one(Bonfire.Data.Social.PostContent.t()) | nil,
  replying_to: map() | nil,
  thread: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  thread_id: Needle.UID.t() | nil,
  thread_named: Ecto.Schema.has_one(Bonfire.Data.Identity.Named.t()) | nil,
  thread_post: Ecto.Schema.has_one(Bonfire.Data.Social.Post.t()) | nil,
  thread_post_content:
    Ecto.Schema.has_one(Bonfire.Data.Social.PostContent.t()) | nil,
  thread_replies: Ecto.Schema.has_many(t()),
  total_replies_count: integer() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `reply_to` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `reply_to_id` (`Needle.UID.t() | nil`)
- `thread` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `thread_id` (`Needle.UID.t() | nil`)
- `direct_replies_count` (`integer() | nil`)
- `nested_replies_count` (`integer() | nil`)
- `total_replies_count` (`integer() | nil`)
- `path` (`EctoMaterializedPath.UIDs.t() | nil`)
- `activities` (`Ecto.Schema.has_many(Bonfire.Data.Social.Activity.t())`)
- `activity` (`Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil`)
- `controlled` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t())`)
- `like_count` (`Ecto.Schema.has_one(Bonfire.Data.Edges.EdgeTotal.t()) | nil`)
- `boost_count` (`Ecto.Schema.has_one(Bonfire.Data.Edges.EdgeTotal.t()) | nil`)
- `post` (`Ecto.Schema.belongs_to(Bonfire.Data.Social.Post.t()) | nil`)
- `post_content` (`Ecto.Schema.belongs_to(Bonfire.Data.Social.PostContent.t()) | nil`)
- `path_sorter` (`any() | nil`)
- `pinned` (`Ecto.Schema.has_one(Bonfire.Data.Edges.Edge.t()) | nil`)
- `replying_to` (`map() | nil`)
- `reply_to_post` (`Ecto.Schema.has_one(Bonfire.Data.Social.Post.t()) | nil`)
- `reply_to_post_content` (`Ecto.Schema.has_one(Bonfire.Data.Social.PostContent.t()) | nil`)
- `reply_to_created` (`Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil`)
- `direct_replies` (`Ecto.Schema.has_many(Bonfire.Data.Social.Replied.t())`)
- `thread_replies` (`Ecto.Schema.has_many(Bonfire.Data.Social.Replied.t())`)
- `thread_post` (`Ecto.Schema.has_one(Bonfire.Data.Social.Post.t()) | nil`)
- `thread_named` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Named.t()) | nil`)
- `thread_post_content` (`Ecto.Schema.has_one(Bonfire.Data.Social.PostContent.t()) | nil`)

# `ancestor_ids`

# `ancestors`

# `arrange`

# `build_child`

# `changeset`

# `children`

# `delete`

# `depth`

# `descendants`

# `get`

# `make_child_of`

# `parent`

# `parent_id`

# `path`

# `path_ids`

# `put`

# `root`

# `root?`

# `root_id`

# `siblings`

# `subtree`

# `where_depth`

# `where_root_in`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
