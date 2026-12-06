# `Bonfire.Social.Marker`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/marker.ex#L1)

Canonical per-account reading position for a feed, shared by the web UI and
the Mastodon-compatible markers API.

One small mutable row per `{account, feed_name}`, written with an atomic
upsert (so high-frequency scroll saves never read-modify-write a larger
structure, and concurrent tabs/clients can't clobber each other).

Positions are last-write-wins: a marker is "where I am", not a high-water
mark, so it must be able to move backward for cross-device resume to work
(Mastodon behaves the same; its clients enforce monotonicity themselves).

`account_id` holds the account's pointer id like `Seen` subjects do, falling
back to the user id when no account is resolvable from the given subject.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
