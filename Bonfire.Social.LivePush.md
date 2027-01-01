# `Bonfire.Social.LivePush`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/live_push.ex#L1)

Telling whoever has this open, right now.

One function does it: `emit_live/3` broadcasts an activity to the feeds it reached, publishes it to GraphQL subscribers, shows it in the thread anyone is reading, bumps their unseen counters, and flashes it to people who are online. `hide_live/2` is the same for a retraction.

Durable delivery is not here and never runs from here: that is `Bonfire.Notify.FanOut`, reached after the transaction commits, and sending from both places would deliver everything twice. The two are meant to be different: a missed broadcast is harmless because the feed row is the record, while a missed notification is a real loss.

Called after a commit, from whoever committed: the Epic's Act for posts, and the funnel's own exits for edges, messages and the post-hoc publish route.

# `emit_live`

Broadcasts an activity to everyone who has somewhere it appears open, and returns it.

Takes an activity or an object carrying one, plus the feed ids it was published to.

Options:
  * `:object` — a different object to show the activity as being about, for an edge whose own object
    is the thing being liked or boosted rather than the edge.
  * `:notify` / `:notify_feeds` — which of the feeds are notifications, since those are the ones
    whose unseen counters move and whose owners get a flash. Accepts the map the write path already
    built, a list of feed ids, or `true` to mean all of them.
  * `:box` — which counter the notifications belong to, `:notifications` (default) or `:inbox`.
  * `:push_to_thread` — whether anyone reading the thread should see it appear, default true.

# `emit_live_message`

The live half of sending a direct message: everything `emit_live/3` does, plus what only messages need.

A DM has one more audience than a notification does, the messages list itself, so everyone in the conversation is told a thread has a new message even if they are looking at the list rather than the thread. Counters go to the inbox box rather than notifications, since that is the badge a DM moves.

# `hide_deleted_live`

Tells anyone who has the activity itself open that it's deleted. Not for one that only leaves a feed (eg. a group's submissions), as it would vanish while being read.

# `hide_live`

Tells the pages showing these feeds that an activity is gone from them. When it's deleted, its readers are told by `hide_deleted_live/1`.

The payload carries `feed_ids` like `:new_activity` does, so a subscriber that tracks several feeds (the Mastodon streaming socket) can match the retraction to the right stream. Already-delivered notifications are not recalled, which is what the delivery job's existence check covers for the ones that haven't gone out yet.

# `increment_counters`

Tells whoever has these feeds open that each has one more unseen item: here, or from `Bonfire.Notify.FanOut` for who is still to be told when that extension is installed.

# `placeholder_filled`

Tells anyone who has the thread open that the post `id`, which was missing from it, can now be shown in its place (`Bonfire.Social.Threads.placeholder_filled/1`). `emit_live/3` pushes the post too, but while it is still being created.

# `prepare_activity`

Preloads an activity to the point where it can be displayed.

The same set the feed itself uses, so what a live-rendered activity shows matches what a reload would.

# `scheduled_date`

The date a scheduled object's id carries, or nil if it is not dated in the future.

# `scheduled_for_later?`

Whether the object (or the activity's own object) has an id dated in the future, so reads hide it until then.

# `set_counter`

Tells whoever has this feed's badge open how many unseen items it has left, once some of them were read.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
