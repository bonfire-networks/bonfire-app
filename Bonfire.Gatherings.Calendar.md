# `Bonfire.Gatherings.Calendar`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/contexts/calendar.ex#L1)

An event for calendars: whether it lasts whole days, the "Add to calendar" links of the web calendars, and its iCalendar (ICS) file.

# `all_day?`

Whether the event lasts whole days, in its own time zone (`time_span.timezone`, else UTC): it starts at midnight and ends at midnight, or the last minute of a day, or has no end (`DatesTimes.all_day?/2`). Reads the event's `time_span` as loaded; it loads nothing, so an event with none loaded is not all day. An event with no start is not all day.

# `ics_preloads`

What `to_ics/2` reads of an event, for the callers to preload: the card's data (`Bonfire.Gatherings.Web.Preview.EventLive.preloads/0`) and the creator (`created.creator` with their `profile`, `shared_user`, which tells a person from an organisation in their URL, and `character.peered`) for the organizer. Cost: the preload is batched, so it adds the same 6 queries (`created`, `creator`, `profile`, `shared_user`, `character`, `peered`) for one event or for a whole page of them, and one row of each for every different creator.

# `links`

The links of the "Add to calendar" menu (`providers/0`), as a map by provider id, or `nil` for an event with no start. An `:ics` item links to the event's ICS file (for Apple Calendar, Thunderbird, the Outlook desktop app and the like). Each web calendar's opens the calendar's own form for a new event, filled in with the event's name, its description in plain text (cut at a word to `[Bonfire.Gatherings.Calendar, :link_description_length]` characters, 1000 by default, as a URL has a length limit; the ICS file keeps it whole) followed by its URL, its place (name and address, else its online address), and when it happens (Proton's has no time parameters, so none).

The times are in UTC (Google, Outlook), so each calendar shows them in the viewer's zone. Yahoo and AOL read the times as the clock of whoever opens the link, so they get the event's own clock, or the viewer's when `opts` has `client_timezone` (a zone name, known for a signed-in viewer). An all-day event gives days instead, with the day after the last as its end (Yahoo: one day as a duration, several as a start and an end, which it shows as a timed event). Those calendars need an end: for an event with no end, it is the start plus `default_duration` (`[Bonfire.Gatherings.Calendar, :default_duration]`, an hour by default), where its ICS file (`to_ics/1`) has none.

Reads the event's `post_content`, `time_span`, `primary_geolocation` (with its `geolocation`) and `extra_info` as loaded (what `Bonfire.Gatherings.Web.Preview.EventLive.preloads/0` loads) and the event's page URL (a remote event's own, so `:peered` too); it loads nothing.

# `menu_options`

The options of the menu setting, as `{id, name}` for each of `providers/0` in the configured order (the settings page lists them as the shown and hidden items), `{id, name, :fixed}` for one with `fixed: true`. `context` is unused.

# `menu_providers`

The providers the viewer's "Add to calendar" menu shows, in the order they chose: the setting `[Bonfire.Gatherings.Calendar, :menu]` (the ids of the shown providers, in order; a member's own, else the instance's), or every provider in the configured order when none is saved. A provider with `fixed: true` is always shown at its place in the configured list. An id saved that is no longer a provider is skipped, and a provider added to the config after a list was saved is hidden for whoever saved it, until they show it in their settings. A guest has the instance's.

`context` is as for `Settings.get/3` (a `current_user`, or the assigns' `__context__`). Reads the settings already loaded: no query, and a call per render.

# `move_to_top`

Moves the provider with this id (text or atom) to the top of the signed-in viewer's own saved menu order (`menu_providers/1`), as a click on its item does. It changes nothing for a guest (no settings), for an id the viewer's menu doesn't show, for a `fixed` provider, or for the one that is already first of those that can move, so those cost nothing. The saved list holds only the providers that can move. Otherwise one settings write at user scope (the instance's list stays as it was): an upsert of the member's settings row, and the cached settings of the member are updated. Returns `:ok`, or `{:error, reason}` when the write is refused.

# `provider_name`

The name of a provider to show: its `label` when it has one (the items made by `subscribe_links/3`), else the one it is configured with, since brand names are not translated. A name that is a phrase is localised by its id: "Work or school" (`:outlook_work`), "Desktop app" (`:outlook_desktop`) and "Download iCal" (`:ics`).

# `providers`

The items of the "Add to calendar" menu, from the config (`[Bonfire.Gatherings.Calendar, :providers]`, in the order shown): maps with `id`, `name`, `format`, a web calendar's `url`, and an optional `group` (items with the same one share a submenu of that name), as described there. An instance or an extension adds a calendar, takes one out, or regroups them by setting that list, with no code (for a calendar that takes a format of its own, `{Module, :function}`).

# `read`

Reads the event with this id as the viewer may see it (`current_user` in `opts`, none for a guest), with what `links/1` and `to_ics/1` read loaded: `{:ok, event}`, or `{:error, :not_found}` for an id that is no event or one the viewer may not read (the two are not told apart).

# `subscribe_links`

The items of the "Subscribe in calendar" menu for a calendar feed, as `[{provider, href}]` in the viewer's order (`menu_providers/1`, so the same setting and order as "Add to calendar"): each provider that has a `subscribe` format (see `providers/0`), then "Copy link" (`%{id: :copy}`, not a provider: it is always last, and its href is `url` itself).

`url` is the feed's absolute `https://` ICS URL (a signed-in user's carries their token: see `Bonfire.UI.Social.FeedController.feed_path/4`), `name` is what the calendar is called, and `context` is as for `menu_providers/1`. A provider's `subscribe` format gives: `:webcal` the URL with the `webcal://` scheme (Apple Calendar, Thunderbird and most other apps), `:google` Google's page with that `webcal://` URL as its `cid`, `:outlook` Outlook's "add from web" page on the host of the provider's `url`, with the feed's URL and name.

Limitations: Google's and Outlook's subscribe links are not documented by them, so they can change; a calendar that takes neither a `webcal://` URL nor a link of its own (Nextcloud, Proton, Fastmail and others) is reached by "Copy link". The first item (`:ics`) is labelled "External app" here. Cost: no query, a settings read as `menu_providers/1`; a link per item.

# `to_ics`

An event, or a list of events, as an iCalendar file (RFC 5545): a `VCALENDAR` (`METHOD:PUBLISH`) with a `VEVENT` for each event that has a start, so the same function serves the file of one event and a calendar to subscribe to. Returns the file as a binary.

Each `VEVENT` has a `UID` that stays the same: the event's canonical URI (`URIs.canonical_url/1`: the origin's URL for a remote event, ours for a local one), so the same federated event has the same UID from every instance. It has an `ORGANIZER` as iTIP requires of a published event (RFC 5546 section 3.2.1) and no `ATTENDEE`: the creator's profile URL (their own for a remote creator) with their name as `CN`, the URL alone for a creator with no name, and none for an event whose creator is not loaded (`ics_preloads/0`, which costs 6 batched queries). It also has a `DTSTAMP` (when the event was made, so the file only changes when the event does), `DTSTART` and `DTEND` in UTC, `SUMMARY`, `DESCRIPTION` as plain text, `LOCATION` (as in `links/1`), `GEO` when the place has coordinates, and `URL`. An all-day event has dates instead, with the day after the last as `DTEND`. An event with no end has no `DTEND` (RFC 5545 reads it as an instant, or for dates as one day), where `links/1` adds a default length.

Limitations: the UID changed from the earlier `<id>@<host>`, so calendars already subscribed replace each event once, and importing an older download again duplicates it. The organizer is a profile URL rather than a mailto address, so an app that wants an email to reply to has none. Times are always UTC (no `VTIMEZONE`), which is right for one-off events but would show recurring events at the wrong hour across a daylight saving change. The `ical` library ends lines with CRLF and folds them at 75 octets, without splitting a UTF-8 character (always on, with no option to turn it off). It also escapes `,` and `;` in `URL`. Reads the same loaded data as `links/1`.

Options, for a calendar to subscribe to: `name` is the calendar's name (`NAME` from RFC 7986, and `X-WR-CALNAME`, which most apps show for the subscription; text only, `,` `;` and `\\` are escaped), and `refresh` (`true`) adds how often to fetch it again (`REFRESH-INTERVAL` and `X-PUBLISHED-TTL`), from `[Bonfire.Gatherings.Calendar, :refresh_interval]` (6 hours by default). This is only a hint: apps decide for themselves (Google fetches about daily whatever it says, Thunderbird every 30 minutes). Without options the file has neither, as for one event.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
