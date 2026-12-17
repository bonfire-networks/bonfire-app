# `Bonfire.Social.Import.Subscriptions`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/import/subscriptions.ex#L1)

The links people keep in sync (`Bonfire.Social.Import.Subscription`): saving one when an import from a link asks for it, and finding a person's.

# `data`

What a subscription holds, as the map it keeps in `extra_info`, with string keys.

# `due`

The subscriptions that are due to be fetched: those whose next fetch time has come.

# `get`

The subscription with this id, or nil.

# `get_by_link`

The person's subscription to `link`, or nil.

# `imported_count`

How many things came in from the subscription's link for its owner, counted by what they record of where they came from (`imported_from` in their `extra_info`, as an event of `Bonfire.Gatherings.Import.ICal` does).

# `list`

The person's own subscriptions, newest first, leaving out those they keep for the instance (see `list_instance_wide/0`).

# `list_instance_wide`

The subscriptions kept for the whole instance (see `subscribe/2`), newest first, whichever admin keeps each.

Limitation: it does not check that the caller may block for the instance, so the caller must.

# `min_interval`

The shortest time between two fetches of a link, in minutes: `[Bonfire.Social.Import.Subscriptions, :min_interval]` (a duration in milliseconds, an hour by default). An interval below it, as a feed's own may be, is raised to it when the next fetch is set.

# `set_interval`

Changes how often a subscription is fetched, to `minutes` (kept as given, raised to `min_interval/0` when the next fetch is set), and sets the next fetch one interval from now. Returns the subscription as it is now.

Limitation: it does not check that `subscription` is the caller's, so the caller must (`list/1` and `get_by_link/2` give only a person's own).

# `smallest_interval`

The shortest interval in use, in minutes, with none shorter than `min_interval/0`, or nil with no subscription. The tick waits this long.

Limitation: it reads every subscription's interval from its JSON, with no index.

# `sources`

What a subscription imports: a list of `%{"source", "link", "keys", "options", "stage_options", "etag", "last_modified"}`, one per source, each fetched from its own `link` (which is not the subscription's own link when a pasted page led to a feed).

A subscription saved before it could have several is read as one, from the same keys at the top of its data.

# `stop`

Stops keeping a link in sync: removes the subscription. What was imported from it stays, and is no longer updated or hidden by a sync.

Limitation: like `set_interval/2`, it does not check whose it is.

# `subscribe`

Saves `user`'s subscription to `attrs.link` (or updates the one they have, so the same link is never subscribed twice by the same person). `link` is the link as it was pasted, and what the subscription is listed under, with its `name` (what the first source staged it as, such as a calendar's title; kept at the top of the saved data as `"name"`, and none when the source gave none; `sync/1` updates it). Each source it is imported with is one of its `sources` (see `sources/1`): `source` (the import source's key), `source_link` (the link that source staged, such as the feed a pasted page links; `link` when not given), `keys` and `options` (what was picked), `stage_options`, and `etag` and `last_modified` (the headers the source's link answered with). Subscribing again with the same `source` and `source_link` replaces that source's entry, and with another one adds it. `interval` is in minutes, else `refresh_minutes` as the source's feed gives it, else a day.

It is next due after one interval. Returns `{:ok, subscription}`.

`scope: :instance_wide` keeps the link for the whole instance (kept as `"scope"`): `sync/1` imports it for the instance, while `user` (its owner, an admin) may still block for the instance. It is found by `list_instance_wide/0`, never by the owner's `list/1` or `get_by_link/2`, and an admin keeping a link the instance already keeps updates that one subscription, whoever owns it. Only the caller checks that `user` may do this (`Bonfire.Common.Import.import_staged/3` does).

Limitations: finding the same link is a JSON lookup narrowed by owner (or by scope, for the instance), with no index; the link is compared as given, so the same feed under two spellings is two subscriptions. The first source's `source`, `keys`, `options`, `stage_options`, `etag` and `last_modified` are also kept at the top of the saved data, as they were before a subscription could have several sources; a reader should use `sources/1`.

# `sync`

Fetches each source of a subscription again, from the link that source staged (see `sources/1`; the pasted page is not fetched again), and imports what changed, as its owner: the new items are imported, the ones the source says changed are updated (the source reads `sync: true` in `materialize/3`), and the source's `sync_gone/3`, if it has one, hides what left the link.

Each link is asked with the `ETag` and `Last-Modified` it last gave, and `{:ok, :not_modified}` is returned when all answer `304 Not Modified`, changing nothing. Otherwise it returns `{:ok, staged}` (the fresh staging, whose `dir` holds the queued jobs' files), or with several sources `{:ok, [staged]}`, one for each that gave a file. Either way, and when the fetch fails (`{:error, reason}`), the subscription is next due after its interval, and its last fetched time is set.

A subscription kept for the instance (see `subscribe/2`) is imported for the instance. Once its owner may no longer block for the instance, nothing is fetched or imported, and `{:error, :not_permitted}` is returned, while its next due and last fetched times still move on, so it is not tried again at every tick.

Limitations: a feed with several keys (`keys`) is imported for them all in one go; the subscription's saved options are those of the first import; it does not queue itself, a worker calls it; a subscription kept for the instance stops syncing when its owner is no longer an admin, even when other admins remain, until one of them keeps the link again.

# `sync_now`

Makes a subscription due now and wakes the tick (`Bonfire.Social.Import.SubscriptionsTick`), which queues its sync in the background. Returns `{:ok, subscription}`. Nothing is fetched here.

Limitations: the sync runs when the tick job and then the sync job get their turn in the queue, not at once; it does not check that `subscription` is the caller's, so the caller must (`list/1` and `get_by_link/2` give only a person's own); a subscription already waiting or running is not queued twice.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
