# `Bonfire.Posts.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_posts/blob/main/lib/live_handlers/posts_live_handler.ex#L1)

# `handle_event`

# `post_changeset`

# `publish_post`

Shared helper: parse raw LiveView params and publish a post.
Called by `handle_event("post", ...)` and any other handler (e.g. broadcast) that needs the
full post-publish pipeline: param cleaning → changeset validation → upload handling →
circle/permission transform → `Bonfire.Posts.publish/1`.

Returns `{:ok, published}` or `{:error, reason}`.

# `sigil_p`
*macro* 

# `transform_circles_for_backend`

Transform form params (`to_circles`, `verb_permissions`) into the backend
shape the boundary/publish opts expect — a `{to_circles, verb_grants}`
tuple. Public so other composers (poll, page, …) can reuse the same
audience/verb plumbing the post composer does.

# `write_feedback`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
