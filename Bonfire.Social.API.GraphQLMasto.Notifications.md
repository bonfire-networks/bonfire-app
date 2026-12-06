# `Bonfire.Social.API.GraphQLMasto.Notifications`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/api/graphql_masto/notifications.ex#L2)

Resolves Bonfire notification feed entries into Mastodon API notification candidates.

Notification verbs are filtered in the feed query. Create/reply entries reach the notifications feed only because the user was mentioned, replied to or directly addressed, which Mastodon models as `mention`.

# `get_for_user`

Resolves one notification candidate by ID for the given user.

# `list_for_user`

Lists notification candidates for a user in a single feed query.

Returns `{:ok, candidates, page_info}`, filtered by the requested
`types`/`exclude_types`/`account_id`.

# `published_candidate`

A streamed activity as a notification candidate, through the list's node, run with the activity as root (`Helpers.run_published/4`); nil if it is no notification a client knows.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
