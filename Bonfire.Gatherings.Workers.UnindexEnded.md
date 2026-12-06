# `Bonfire.Gatherings.Workers.UnindexEnded`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/workers/unindex_ended.ex#L1)

Takes out of the search index the events that ended longer ago than `[Bonfire.Gatherings.Events, :unindex_ended_after]` (a duration, 30 days by default), so the index holds upcoming and recent events. Run daily by `Oban.Plugins.Cron`.

Each run takes the events that crossed that line in the last week, rather than every event that ever did, so its work stays the size of a week's events; a run missed for longer than that leaves those in the index, where search drops them anyway (the events page lists upcoming events only).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
