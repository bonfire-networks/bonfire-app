# `Bonfire.Notify.Broadcast`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/broadcast.ex#L1)

Context for admin broadcast announcements.

# `broadcast`

Publishes a post and pushes it to the appropriate audience's notification feeds,
including web/native push where enabled. Delegates to `broadcast/3` after publishing.

- `boundary: "public"` or `boundary: "local"` → all local users
- custom `to_circles` → members of those circles

Returns `{:ok, published, recipient_count}`.

# `broadcast`

Pushes an already-published post to the appropriate audience's notification feeds.
Called from the live handler after `Bonfire.Posts.LiveHandler.publish_post/3`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
