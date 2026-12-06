# `Bonfire.Social.API.GraphQLMasto.Adapter`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/api/social_masto_adapter.ex#L2)

Social API endpoints for Mastodon-compatible client apps.

Feeds, favourites and single-status reads run through the GraphQL Schema via `Absinthe.run`
(the preloaded `feedActivitiesPreloaded`/`myLikes`/`status` resolvers) and map via
`Bonfire.API.MastoCompat.Mappers.*`. A few by-id/low-volume reads (thread context, pin state,
update) call Bonfire context functions (`Objects.read/2` etc.) directly — see
GRAPHQL_FIRST_MASTO_PLAN.md for why those stay direct.

# `bookmark_status`

# `bookmarks`

Get posts bookmarked by the current user, most recently bookmarked first

# `boost_status`

# `clear_notifications`

Clear all notifications for the current user

# `create_report`

Create a new report (flag).

Implements POST /api/v1/reports

# `delete_status`

Delete a status, answering it as it was read before; only its author may, as in Mastodon. One's own reblog is undone as an unreblog.

# `dismiss_notification`

Dismiss a single notification

# `favourites`

Get posts favourited/liked by the current user

# `feed`

# `grouped_notifications`

Maps the existing notification feed's page-local grouping to Mastodon v2.

# `like_status`

# `list_reports`

List reports created by the current user.

Implements GET /api/v1/reports

# `notification`

# `notification_policy`

Mastodon's NotificationPolicy: Bonfire filters no notifications, so every kind is accepted and nothing waits (masto-live-fixes decision 3). `:v1` is Mastodon 4.3's shape (booleans), `:v2` 4.4's (`for_*`).

# `notifications`

# `notifications_unread_count`

Mastodon's unread notifications count, read through GraphQL (masto-live-fixes decision 5), counted no further than `limit` as Mastodon does (default 100, at most 1000).

# `pin_status`

# `pinned_statuses`

Get pinned statuses for a user

# `published_status`

A streamed activity as a Mastodon status, through the selection a timeline uses, run with the activity as root (`Helpers.run_published/4`); nil if it maps to nothing.

# `read_status`

Reads a Mastodon status through GraphQL, shared by GET and interaction responses.

# `read_statuses`

Reads Mastodon statuses by object id through GraphQL (`statuses(ids:)`) in one run, in the order given; those the viewer may not read are left out.

# `search_statuses_for_api`

Search for statuses/posts, called by the Search adapter.

# `show_report`

Get a specific report by ID.

Implements GET /api/v1/reports/:id

# `show_status`

Get single status by ID

# `status_context`

Get thread context (ancestors and descendants)

# `status_favourited_by`

# `status_reblogged_by`

# `status_source`

Get the source (raw text) of a status for editing

# `unbookmark_status`

# `unboost_status`

# `unlike_status`

# `unpin_status`

# `update_status`

Edit a status. Like Mastodon's update service, a blank body falls back to the submitted warning as text, and the warning is always replaced by the submitted value (or cleared when omitted).

# `user_activities_feed`

Profile timeline for a specific account (their posts + boosts/reblogs).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
