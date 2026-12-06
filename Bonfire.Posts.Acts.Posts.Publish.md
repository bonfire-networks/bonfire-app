# `Bonfire.Posts.Acts.Posts.Publish`
[🔗](https://github.com/bonfire-networks/bonfire_posts/blob/main/lib/acts/posts.publish.ex#L1)

Creates a changeset for publishing a post

Epic Options:
  * `:current_user` - user that will create the post, required.
  * `:post_attrs` (configurable) - attrs to create the post from, required.
  * `:post_id` (configurable) - id to use for the created post (handy for creating
    activitypub objects with an id representing their reported creation time)

Act Options:
  * `:id` - epic options key to find an id to force override with at, default: `:post_id`
  * `:as` - key to assign changeset to, default: `:post`.
  * `:attrs` - epic options key to find the attributes at, default: `:post_attrs`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
