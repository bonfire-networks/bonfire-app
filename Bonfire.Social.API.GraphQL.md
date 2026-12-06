# `Bonfire.Social.API.GraphQL`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/api/social_api_graphql.ex#L3)

Social API fields/endpoints for GraphQL

# `feed`

# `feed_filter_keys`

List of valid filter keys that can be passed to feed queries

# `feed_media`

# `feed_objects`

# `feed_preloaded`

# `get_activity`

# `get_notification`

# `get_post`

# `get_status`

# `get_statuses`

# `get_thread_context`

# `group_activities`

Resolver for the group_activities connection using the group's outbox feed ids.

# `list_posts`

# `my_bookmarks`

# `my_likes`

# `resolve_creator`

Resolves an object's author: synchronously from a `:with_creator`-preloaded `created.creator`, else by loading the `created` mixin. Shared by every object type that has one (posts, polls).

# `resolve_loaded_activity`

An object's `activity`: one already loaded, with its preloads (favourites' tags), since Dataloader would reload it bare; else batched by Dataloader. Shared by posts and messages.

# `resolve_loaded_media`

A post's or activity's `media`: the preloaded list (the feed's `:with_media`), else batched by Dataloader. An unloaded association would reach Absinthe, which wraps it into one item whose fields are all nil (live run L3).

# `resolve_object_interaction`

Whether the viewer liked, boosted or bookmarked an object (`batch`: `:liked`, `:boosted`, `:bookmarked`), keyed by the object's own id, so a boost or like row says what the reader did to the post. Shared by posts and polls.

# `resolve_post_content`

An object's `post_content`: the preloaded one when there is one, else batched by Dataloader. Shared by posts and messages.

# `unseen_notifications_count`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
