# `Bonfire.API.MastoCompat.Mappers.Status`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/mappers/status.ex#L2)

Maps Bonfire Activity/Post objects to Mastodon Status format.

This module consolidates all status transformation logic that was previously
scattered across multiple prepare_* functions. It handles:

- Timeline statuses (from Activity objects)
- Reblog/boost statuses (nested Post objects)
- Notification statuses
- Fallback statuses (when object data is incomplete)

## Usage

    # Timeline status
    Mappers.Status.from_activity(activity, current_user: user)

    # Reblog (nested in a boost)
    Mappers.Status.from_post(post, is_reblog: true)

    # Notification status
    Mappers.Status.from_post(post, for_notification: true, current_user: user)

# `build_regular_status`

# `from_activity`

Transform a Bonfire Activity into a Mastodon Status.

## Options

- `:current_user` - The current user (for interaction states)
- `:for_notification` - Set true when building status for notification
- `:fallback` - Set true when object data may be incomplete

## Examples

    iex> from_activity(activity, current_user: user)
    %{"id" => "123", "content" => "Hello", ...}

# `from_activity_object`

The status an activity is about: its object, completed by the activity itself. An activity's media, counts and thread are its object's (they join on `object_id`), so they describe the post whether the activity is its creation or a like, boost or edit of it. The author is the object's creator, never the activity's subject, who on a like is the one who liked it.

Whether the reader liked, boosted or bookmarked it comes from the object's own flags (`Fragments.object_interactions/0`), not from the activity's `*_by_me`, which are keyed by the activity's id and so, on a boost, describe the boost.

# `from_graphql`

Transform a GraphQL `:post` node map (from `Absinthe.run`, string-keyed) into a
Mastodon Status. GraphQL-output mapper for REST-on-GraphQL endpoints
(GRAPHQL_FIRST_MASTO_PLAN.md Phases 5–8): the query aliases its selections to
snake_case keys matching the struct field names (`post_content`, `liked_by_me`, …)
so the shared builders read them via `Helpers.get_field/2` with no shape-specific
branching, letting struct-shaped `from_post/2` callers collapse into this shape.

# `from_graphql_activity`

Like `from_graphql/2` but for an activity-shaped GraphQL node (feed or single-status
resolver). Delegates to `from_activity/2`, which handles the boost/reblog wrapper. Use
for timelines/single-status reads (boost must render as a reblog); use `from_graphql/2`
for post-shaped nodes (favourites).

# `from_post`

Transform a Bonfire Post into a Mastodon Status.

Used for reblog scenarios where we have a Post object without the outer Activity.

## Options

- `:is_reblog` - Set true when this Post is being nested in a reblog field
- `:for_notification` - Set true when building status for notification
- `:current_user` - The current user (for interaction states)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
