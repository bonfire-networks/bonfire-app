# `Bonfire.Gatherings.CalendarFeed`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/contexts/calendar_feed.ex#L1)

A feed as a calendar to subscribe to: the upcoming events of any feed (the local feed, a person's, ...), as an iCalendar file, which a calendar app fetches again from time to time. Served by `Bonfire.UI.Social.FeedController` for `/feed/:feed_name[/:param]/feed.ics`.

# `feed`

The calendar of the events in a feed, as the file of `Calendar.to_ics/2`, named and with its refresh hint: `{:ok, ics}`.

`feed_name` and `filters` are those of `Bonfire.Social.FeedLoader.feed/3`, so the feed's own filters apply (eg. `by` for a person's), on top of the events-only and upcoming filters. Each event is shown only if the viewer (`current_user` in `opts`, none for a guest) may read it. Other `opts` are `limit` and `after`, as for a feed, and `category` and `tag` (a username or id each), which keep to the events of that category (with its subtopics) and with that tag, both for those with both, as the events page does (`Bonfire.Gatherings.Events.tag_groups/3`): `{:error, :not_found}` when either is not found for the viewer.

Limitations: one page of the feed, at most `limit/1` events of those that ended within the last `past_days/1` days or are still to come: the upcoming ones first, soonest first, then the past ones, latest first (the feed sort `:upcoming_first`), so a calendar with more loses its oldest past events, then its furthest upcoming ones. The `limit` of `opts` is ignored, as the feed route's page size is not a calendar's. It does not check that the viewer may open the feed itself: the caller does. Federated events are included as the feed holds them.

Cost: the feed's own query, plus one query per mixin of the events (their post content, time span, place and links) and one for their `peered`, for the whole page. The creators (the organizer of each event) add 6 more queries (see `Bonfire.Gatherings.Calendar.ics_preloads/0`), also for the whole page whatever its size.

# `limit`

The most events a calendar holds (`[Bonfire.Gatherings.CalendarFeed, :limit]`, 100 by default): upcoming ones first, then the latest past ones (see `feed/3`). The viewer's own setting (`current_user` in `opts`) wins over the instance's; a guest gets the instance's. It replaces the page size of the feed route.

# `name`

The name apps show for the calendar: the instance's name and what the feed is (its preset name, eg. `local`).

# `past_days`

How many days back the calendar reaches: events that ended within that many days are in it (`[Bonfire.Gatherings.CalendarFeed, :past_days]`, 15 by default). The viewer's own setting (`current_user` in `opts`) wins over the instance's; a guest gets the instance's. Limitation: it is the same for every feed, and 0 leaves out whatever has already ended.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
