# `Bonfire.API.MastoCompat.Mappers.Notification`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/mappers/notification.ex#L2)

Maps Bonfire Activity objects to Mastodon Notification format.

Handles transformation of Bonfire activities into Mastodon-compatible notifications,
including mapping verb IDs to notification types and conditionally including status objects.

## Notification Types

Per Mastodon API spec:
- `follow` - Someone followed you
- `follow_request` - Someone requested to follow you
- `mention` - Someone mentioned you in their status
- `reblog` - Someone boosted one of your statuses
- `favourite` - Someone favourited one of your statuses
- `poll` - A poll you have voted in or created has ended
- `status` - Someone you enabled notifications for has posted
- `update` - A status you interacted with has been edited
- `quote` - Someone quoted one of your statuses
- `quoted_update` - A status you quoted has been edited

## Usage

    Mappers.Notification.from_activity(activity, current_user: user)

# `from_activity`

# `from_candidate`

Transform a Bonfire Activity into a Mastodon Notification.

Returns nil if the notification is invalid (missing required fields).

## Options

- `:current_user` - The current user viewing the notification
- `:status` - Canonical GraphQL status supplied by the notification adapter; an explicit nil suppresses fallback mapping

## Examples

    iex> from_activity(activity)
    %{"id" => "123", "type" => "follow", "account" => %{...}}

    iex> from_activity(invalid_activity)
    nil

# `type_for`

What a Mastodon client calls this activity, as a notification to `reader`, or nil for something its vocabulary has no name for. Decided the way the notification list and push decide it: what the reader experiences it as, then the Mastodon type the notification categories declare for that.

Needs what `Bonfire.Social.Activities.experienced_as/2` reads: the verb, the object with its `post_content`, the tags (to know whether the reader was named), and an ask's edge.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
