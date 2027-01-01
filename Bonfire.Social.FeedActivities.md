# `Bonfire.Social.FeedActivities`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/feeds/feed_activities.ex#L1)

Helpers to create or query a feed's activities.

This is the [context](https://hexdocs.pm/phoenix/contexts.html) for `Bonfire.Data.Social.FeedPublish`, which has two foreign fields:
- id (of the activity, see `Bonfire.Social.Activities`)
- feed (see `Bonfire.Social.Feeds`)

# `any_unseen?`

Whether a feed has at least one unseen item for the current user. Cheaper than `unseen_count/2` when a yes/no is enough.

## Examples

    > any_unseen?(feed_id, current_user: me)
    true

# `base_query`

# `cast`

Casts the changeset to publish an activity to the feeds this creator and opts imply.

Works out the target feeds here rather than at the call site, so deciding which feeds an activity
belongs in stays a feeds concern; `opts[:feed_ids]` overrides it. Mirrors `Acls.cast/3`, and the
rows themselves are built by `put_feed_publishes/2`, the one place every changeset route goes
through, which is what gives a notify job a single place to hang from.

## Examples

    > cast(changeset, creator, opts)
    %Ecto.Changeset{}

# `count_total`

Returns the total count of activities in feeds.

# `delete`

Remove activities from feeds, using specific filters

## Examples

    > filters = [object_id: "123"]
    > Bonfire.Social.FeedActivities.delete(filters)
    {5, nil}

# `delete`

Remove one or more activities from all feeds

## Examples

    > Bonfire.Social.FeedActivities.delete("123", :object_id)
    {1, nil}

# `feed`

# `feed`

# `feed_activities_schema`

# `feeds_for_activity`

Gets a list of feed ids this activity was published to from the database.

Currently only used by the ActivityPub integration.

## Examples

    > feeds_for_activity(%{id: id})
    [feed_id1, feed_id2]

    > feeds_for_activity(id)
    [feed_id1, feed_id2]

    > feeds_for_activity(activity)
    []

# `get_feed_publishes`

Creates the underlying data for `put_feed_publishes/2`.

Options: see `get_publish_feed_ids/1`

## Examples

    > options = [feeds: ["feed123", "feed456"]]
    > Bonfire.Social.FeedActivities.get_feed_publishes(options)
    [%{feed_id: "feed123"}, %{feed_id: "feed456"}]

# `get_publish_feed_ids`

Computes the feed ids for `get_feed_publishes/2`.

Options:
* `:inbox` - list of users/characters whose inbox we should attempt to insert into.
* `:outbox` - list of users/characters whose outbox we should attempt to insert into.
* `:notifications` - list of users/characters whose notifications we should attempt to insert into.
* `:feeds` - list of ids (or objects containing IDs) of feeds to post to.

## Examples

    > options = [outbox: [%{id: "author123"}], inbox: [%{id: "mention987"}], notifications: [%{id: "reply654"}], feeds: ["feed456"]]
    > Bonfire.Social.FeedActivities.get_publish_feed_ids(options)
    ["inbox_feed_id_for_user123", "feed456"]

# `get_publish_feed_ids_classified`

Same as `get_publish_feed_ids/1`, but keeps which of the feeds notify someone.

Knowable from the option keys alone, since `:notifications` and `:inbox` name recipients while
`:outbox` and `:feeds` are places to publish, so this costs nothing beyond the resolution that was
happening anyway. Returns `%{all: [feed_id], notifications: [feed_id]}`, deduplicated and without
nils, `notifications` being a subset of `all`. `Feeds.fan_out_feeds/6` answers the same question
for the route that passes bare feed ids.

# `mark_all_seen`

Marks all unseen items in a feed as seen for the current user.

## Examples

    > mark_all_seen(feed_id, current_user: me)
    {:ok, number_of_marked_items}

# `mark_thread_seen`

Marks the unseen items of one thread in a feed as seen for the current user, including what started the thread (which `Bonfire.Social.Threads.mark_all_seen/2` leaves out).

## Examples

    > mark_thread_seen(:inbox, thread_id, current_user: me)
    number_of_marked_items

# `maybe_enqueue_notify`

Enqueues one notify job for an activity that reaches someone's notifications, or nothing when it reaches nobody's.

Takes `%{feeds: [feed_id], users: [user]}`: the recipients where the write path resolved them,
which it usually did, and the notifying feed ids either way, for the paths that only know those
(a circle's notifications, the admin feeds). A no-op while `bonfire_notify` is disabled or not
installed, so `bonfire_social` never depends on it.

# `maybe_feed_publish`

Creates a new local activity or takes an existing one and publishes to specified feeds

## Examples

    > subject = %{id: "user123"}
    > verb = :create
    > object = %{id: "post456"}
    > feeds = ["feed789"]
    > opts = []
    > Bonfire.Social.FeedActivities.maybe_feed_publish(subject, verb, object, feeds, opts)
    {:ok, %Bonfire.Data.Social.Activity{}}

# `maybe_preload_replied`

# `publish`

Creates a new local activity and publishes to appropriate feeds
TODO: make this re-use the changeset-based code like in Epics instead of duplicating logic (currently it is only used in VF extension anyway)

## Examples

    > subject = %{id: "user123"}
    > verb = :create
    > object = %{id: "post456"}
    > Bonfire.Social.FeedActivities.publish(subject, verb, object, [])
    {:ok, %Bonfire.Data.Social.Activity{}}

# `published_in_any?`

Whether an activity was published to any of these feeds, in one query (`feeds_for_activity/1` would list every feed it reached, thousands for a widely delivered post).

# `put_feed_publishes`

Arranges for an insert changeset to also publish to feeds related to some objects.

The one place FeedPublish rows are built, whichever route asked for them, which is what lets a
notify job be enqueued in exactly one place.

Options: see `get_publish_feed_ids/1`, plus `:notifications_class` — which of these feeds notify
someone, when the caller already knows (`Feeds.fan_out_feeds/6` works it out while fanning out).

## Examples

    > changeset = %Ecto.Changeset{}
    > options = [feeds: ["feed123", "feed456"]]
    > put_feed_publishes(changeset, options)
    %Ecto.Changeset{}

# `put_in_feeds`

Puts an existing activity in these feeds, and pushes it to whoever is watching them unless `push?` is false. Sends nothing out: `maybe_feed_publish/5` is the one that also federates.

# `put_in_feeds_and_notify`

Puts an existing activity in these feeds, and tells `users` of it as for any other activity that reaches their notifications. For an activity that was published for someone else first, and later concerns another person too, such as an answer to their request. Sends nothing out, as `put_in_feeds/3`.

# `query_maybe_exclude_mine`

# `query_module`

# `query_order`

# `schema_module`

# `the_object`

# `unseen_count`

Returns the count of unseen items in a feed for the current user.

With `since:` (a `DateTime`), only those that arrived from then on, which is how a digest counts what is new in its window rather than everything ever left unread.

## Examples

    > unseen_count(feed_id, current_user: me)
    5

    > unseen_count(:inbox, current_user: me, since: yesterday)
    2

    > unseen_count(feed_id, current_user: me, limit: 100)
    100

---

*Consult [api-reference.md](api-reference.md) for complete listing*
