# `Bonfire.Social.Feeds`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/feeds/feeds.ex#L1)

Helpers to create or query (though that's usually done through `Bonfire.Social.FeedActivities`) feeds.

This is the [context](https://hexdocs.pm/phoenix/contexts.html) for `Bonfire.Data.Social.Feed`, a virtual schema with just one field:
- id

# `feed_name`

```elixir
@type feed_name() :: :inbox | :outbox | :notifications
```

Names a predefined feed attached to a user

# `admin_notifications`

# `admins_notifications`

Retrieves the notifications feed IDs for all admins.

# `admins_notifications`

Retrieves the notifications feed IDs for the provided admin(s).

## Examples

### For an admin:

    > Bonfire.Social.Feeds.admin_notifications(admin)
    # Notifications feed ID for the admin

### For a list of admins:

    > Bonfire.Social.Feeds.admins_notifications([admin1, admin2])
    # List of notifications feed IDs for the admins

# `fan_out_feed_ids`

THE single source of truth for "boundary + context → feed ids". Both `feed_ids_to_publish/4`
(the Epic Act path, from the epic's `assigns`) and `target_feeds/3` (the publish/federation-ingest
path, from a changeset or object) extract their context — mentions, reply_to_creator, thread_id —
and delegate here, so the two can never drift apart again (plan: local-remote-feeds.md Phase 0).

`boundary` is a boundary preset name. `opts` may carry `:notify_feeds` (precomputed notify feeds
that OVERRIDE the computed ones — the Act passes these) and `:to_feeds` (extra custom feeds, via
`maybe_custom_feeds/1`). The notify pipeline is `notifications_feeds_of_this/4`
(boundary-aware `within_boundary` filtering + uniform user resolution), and the creator's own
notifications feed is always dropped (no self-notify).

# `fan_out_feeds`

Same as `fan_out_feed_ids/6`, but also returns which of those feeds are notifications-class.

The fan-out already knows: notifying is two of the entries it concatenates. Keeping the answer
saves every later reader from working it out again, whether that is the notify job deciding
whether there is anyone to notify at all, or a caller wanting to publish without
notifying. Returns `%{all: [feed_id], notifications: [feed_id]}`, where `notifications` is a
subset of `all`.

# `feed_id`

Gets the feed ID for a given feed name and subject.

## Examples

### For a character:

    > Bonfire.Social.Feeds.feed_id(:notifications, character)
    # Feed ID for notifications of the character

### For a binary feed name:

    > Bonfire.Social.Feeds.feed_id("notifications", subject)
    # Feed ID for notifications

# `feed_id!`

Gets the feed ID for a given feed name and subject, raising an error if not found.

## Examples

### For a valid feed:

    > Bonfire.Social.Feeds.feed_id!(:notifications, subject)
    # Feed ID for notifications

### For an invalid feed:

    > Bonfire.Social.Feeds.feed_id!(:invalid, subject)
    ** (RuntimeError) Expected feed name and user or character, got :invalid

# `feed_ids`

Retrieves a list of feed IDs based on the feed name and subjects.

## Examples

### For a list of subjects:

    > Bonfire.Social.Feeds.feed_ids(:notifications, [subject1, subject2])
    # List of notification feed IDs for the subjects

### For a single subject:

    > Bonfire.Social.Feeds.feed_ids(:notifications, subject)
    [feed_id]

# `feed_ids_to_publish`

Determines the feed IDs to publish based on the provided parameters.

## Examples

### When called with the `"admins"` boundary:

    iex> Bonfire.Social.Feeds.feed_ids_to_publish(nil, "admins", nil)
    [] # List of admin feed IDS

### When called with a different boundary and some optional feeds:

    > Bonfire.Social.Feeds.feed_ids_to_publish(me, "public", %{reply_to: true}, [some_feed_id])
    [] # List of feed IDs for the provided boundary

# `feed_names`

The feed NAMES (atoms) that make up each multi-bucket feed concept. 

Note the singular `named_feed_id` gives the ONE legacy id for a name (`named_feed_id(:local)` = 3SERS), so it and `feed_names(:local)` (= all local buckets) are complementary, not the same thing.

  * `:local` — legacy `:local` ∪ local buckets
  * `:remote` — legacy `:activity_pub` ∪ remote buckets
  * `:public` — guest-visible: legacy `:guest` ∪ the public buckets
  * `:custom_boundaries` — custom content, both origins (local `to_circles`/`mentions` ∪ non-public remote ingests)
  * `:explore` — all activities: guest ∪ local ∪ remote

# `feed_preset_if_permitted`

# `feed_presets`

# `feed_presets_permitted`

The presets to offer somebody, which is not every preset that exists.

A preset declared `hidden: true` is for code to ask for by name, not for a person to pick: the notifications-class feed is one query the Mastodon API needs and nothing anybody would choose from a list. `feed_preset_if_permitted/2` still finds it, so hiding it costs nothing but its place in the pickers.

# `inbox_of_obj_creator`

Gets the inbox feed ID of the creator of the given object.

## Examples

### For an object:

    > Bonfire.Social.Feeds.inbox_of_obj_creator(object)
    # Inbox feed ID of the object's creator

# `locality_feed_ids`

The origin×boundary bucket ids that the origin filter (`Activities.maybe_filter/3` `:origin`) covers.

When a feed query carries BOTH an `origin` filter and an explicit feed-id list, these ids are stripped
from the list (the origin filter already scopes locality), leaving only non-locality ids (e.g. a group
outbox) to apply alongside the origin filter. See `FeedLoader.feed_query/3`.

# `maybe_create_feed`

Creates a feed for the given subject if it doesn't already exist.

## Examples

### For a new feed:

    > Bonfire.Social.Feeds.maybe_create_feed(:notifications, subject)
    {:ok, feed_id}

### For an existing feed:

    > Bonfire.Social.Feeds.maybe_create_feed(:notifications, existing_subject)
    {:ok, existing_feed_id}

# `maybe_creator_notification`

Checks if a creator notification should be sent for a subject.

## Examples

### When creator is different:

    > Bonfire.Social.Feeds.maybe_creator_notification(subject, other_creator)
    [{:notifications, other_creator}]

### When creator is the same:

    > Bonfire.Social.Feeds.maybe_creator_notification(subject, subject)
    []

# `maybe_custom_feeds`

Retrieves custom feeds if specified in the options.

## Examples

### With custom feeds specified:

    iex> Bonfire.Social.Feeds.maybe_custom_feeds(to_feeds: ["custom_feed_id"])
    ["custom_feed_id"]

# `maybe_my_outbox_feed_id`

Returns the feed ID of the outbox depending on the boundary. 

## Examples

### When the boundary is `"public"`:

    > Bonfire.Social.Feeds.maybe_my_outbox_feed_id(me, "public")
    # Feed ID of the outbox

### When the boundary is `"mentions"` or `"admins"`:

    > Bonfire.Social.Feeds.maybe_my_outbox_feed_id(me, "mentions")
    nil

# `maybe_widget_local_only`

Leaves out of `query` what came from another instance, per `widget_origin_local?/0`, for a content widget whose query is not a feed: each `{binding, field}` is an id (eg. the object, its creator) that must not be a remote one, ie. have no `Peered` row.

# `my_feed_id`

Retrieves the feed ID for a given type and subject.

## Examples

### For a user:

    > Bonfire.Social.Feeds.my_feed_id(:notifications, user)
    # Feed ID for notifications of the user

# `my_home_feed_ids`

Generates the home feed IDs for a user, including extra feeds if specified.

## Examples

### With socket options and extra feeds:

    > Bonfire.Social.Feeds.my_home_feed_ids(socket_or_opts, [extra_feed_id])
    # List of home feed IDs including extra feeds

### Without socket options:

    > Bonfire.Social.Feeds.my_home_feed_ids(_, [extra_feed_id])
    # List of home feed IDs including extra feeds

# `named_feed_id`

Gets the feed ID for a named feed.

## Examples

### For an existing named feed:

    iex> Bonfire.Social.Feeds.named_feed_id(:notifications, [])
    # Feed ID for notifications

### For a binary name:

    iex> Bonfire.Social.Feeds.named_feed_id("notifications", [])
    # Feed ID for notifications

# `named_feed_ids`

The plural of `named_feed_id/2`: resolves a feed NAME to its feed id(s), use it for feeds that map to a list of buckets (e.g. `:local` → `[:local, :local_public, :local_instance_only]`). Returns a list of feed ids or an empty list if none are found.

# `normalize_feed_name`

Normalizes string and legacy atom feed names for comparison.

## Examples

    iex> normalize_feed_name("  Test ")
    "test"

    iex> normalize_feed_name(:test)
    "test"

    iex> normalize_feed_name(nil)
    nil

# `notifications_class_ids`

The feeds whose arrivals are *delivered* to somebody: their notifications feed, and their inbox.

Two feeds rather than one because a direct message lands in the inbox and is still pushed, and because Mastodon models a DM as a `mention` notification, so its API has to see both or a DM is missing from the list and a fetch by its id answers "not found".

**Not what the notification centre counts.** Bonfire keeps direct messages in `/messages`, with their own unread state, and the bell counts the notifications feed alone. So this answers "would this reach them as a notification", not "does this belong in their notifications feed", and the two have deliberately different answers.

# `notifications_feeds_of_this`

Generates a list of notification feed IDs based on mentions and replies.

## Examples

### When there are mentions and a reply to creator:

    > Bonfire.Social.Feeds.notifications_feeds_of_this(me, "public", ["mention1"], "creator_id")
    # List of notification feed IDs

### When no mentions and no reply to creator:

    > Bonfire.Social.Feeds.notifications_feeds_of_this(me, "local", [], nil)
    # List of notification feed IDs for local boundary

# `origin_feed_ids`

The bucket ids that an `origin` filter value reads under `feed_origin_strategy: :addressed`: a signed-in viewer reads all the buckets of the origin (legacy ids included), a guest only its public one. `nil` when the origin is not `:local` or `:remote` (eg. instances), as those are not told by a bucket.

# `require_subject`

`:ok` unless the preset is about one character (it takes `by:`, eg. `user_activities`) and `opts[:subject_user]` is nil, then `{:error, :not_found}`. Use it before loading such a feed for a URL whose character is missing or resolved to none, as `FeedLoader` raises without one. Costs no query.

Limits: it checks only that a character was given, not that the viewer may see it (`FeedLoader` does that with the feed's boundaries).

# `schema_module`

# `scope_to_subject_feeds`

Scopes a preset that does not take `by:` (eg. `recent_discussions`) to the feeds `opts[:subject_user]`'s own page shows: for a group, its outbox and its subtopics' (`Bonfire.Classify.Categories.group_feed_ids_with_subtopics/2`, one extra query), else the character's outbox, put in `opts[:feed_ids]`. Without it such a preset ignores the character and serves the whole instance.

Returns `opts` unchanged when there is no character, or when the preset takes `by:` (it scopes itself). Limits: only a group's subtopics are added, not other related feeds; a character with no outbox gets no `:feed_ids`, so its feed is not scoped. For a group feed the GraphQL API calls `group_feed_ids_with_subtopics/2` directly.

# `subscription_topics`

Resolve the PubSub topic(s) for a `feedActivity` GraphQL subscription, given the
subscription args (`%{feed_name: ...}` or `%{thread_id: ...}`) and the current
user. Returns a list of feed/thread ids matching what `LivePush` broadcasts to:

  * a `thread_id` → that thread's topic
  * `feed_name: "my"` → the viewer's home feeds (`my_home_feed_ids/1`)
  * any other `feed_name` (`notifications`, `local`, `remote`, …) → its feed id

Empty list when nothing resolves (e.g. a user feed requested without a user).

# `target_feeds`

Determines the target feeds for a given changeset, creator, and options.

## Examples

### When given a changeset:

    > Bonfire.Social.Feeds.target_feeds(changeset, creator, opts)
    # List of target feed IDs based on the changeset

### When given an object:

    > Bonfire.Social.Feeds.target_feeds(object, creator, opts)
    # List of target feed IDs based on the object

# `target_feeds_classified`

Same as `target_feeds/3`, but keeps the notifications-class subset (see `fan_out_feeds/6`).

What publishes and what notifies are different questions, and the fan-out answers both at once, so
a caller that needs to know whether anyone is being notified doesn't have to ask again.

# `to_notify_of_this`

# `user_named_or_feed_id`

# `users_to_notify_of_this`

The users a post notifies, boundary-filtered, before they are reduced to feed ids: whoever it replies to, whoever it mentions, and whoever enabled a bell (`Bonfire.Notify.Bells`): for a new post, on its author or on a group it is posted in (`opts[:in]`); for a reply, on its thread (`opts[:thread_id]`, the thread's first post).

The one place both publishing paths ask (the Act's `to_notify_of_this/6`, and `fan_out_feeds/6` for everything else), so bells reach notifications feeds and delivery alike. Bell subscribers go through the same boundary filter as mentions.

Callers that only want somewhere to write rows take `notifications_feeds_of_this/5`;
this exists because whoever is going to notify these people needs the people, and resolving them
once here is cheaper than turning feed ids back into users later.

# `visibility_feed_ids`

The bucket feed ids that a `visibility` filter value (an atom, a string or a list of them) stands for: `:public` is `[:guest, :local_public, :remote_public]`, `:local_instance_only` its one bucket (it has no `feed_names/1` clause, so it is resolved as a single named feed), `:custom_boundaries` is `[:local_custom, :remote_custom]`. A list is the union.

Limit: an unknown value stands for no bucket, so a query on only it matches nothing. `FeedFilters` validation rejects those first.

# `widget_origin_filters`

The filters a content widget adds to its feed, per `widget_origin_local?/0`.

# `widget_origin_key`

The part of a content widget's cache key that its origin setting changes, so a change shows at once.

# `widget_origin_local?`

Whether content widgets (top discussions, recent articles, polls, the spotlight…) show only what was posted on this instance. An instance setting, so that each widget's list can stay cached once for everyone.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
