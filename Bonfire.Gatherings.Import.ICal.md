# `Bonfire.Gatherings.Import.ICal`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/import/ical.ex#L1)

An iCalendar file (`.ics`) as an import source, and the op that imports one of its events as an event.

A file can hold one event (as a Facebook export does) or a whole calendar with hundreds. Staging parses it with `ICal.from_binary/1`, so a broken file is an error rather than an empty import, and writes each event it will import to its own file in the staged dir (`events/<n>.term`) with an index of them (`events_index.term`), so materializing and each job read only what they need.

Limitations: the file is read whole into memory, an event that changes one occurrence of a recurring event (a `RECURRENCE-ID`) comes in as an event of its own, and a start with no time zone (a floating time) is taken as UTC.

# `already_imported`

Which of the staged events (the index of `staged`, a list of maps with `n`, `url` and `uid`) are already here, as a `MapSet` of their `n`: one query for the links (`Bonfire.Federate.ActivityPub.Peered.list_by_canonical_uris/1`), and one for the UIDs of the events with no link.

With `creator_id`, only that person's events count for the UIDs, since a UID is only known to be unique within one calendar's owner; with nil, anyone's do, so only call it that way with events that have a link (staging does, as it doesn't know who imports, and a UID count would tell the importer about other people's events). Limitation: there is no index on the UID, so the lookup is narrowed by creator, and a link is found whoever imported it.

# `calendar_name`

The calendar's own name, from its `X-WR-CALNAME`, with `\,`, `\;`, `\n` and `\\` unescaped, or nil. Read from the file's text, as the parser doesn't keep it.

Limitation: only the first `X-WR-CALNAME` of the file is read (a file of several calendars has the first's), and its parameters and any folded continuation line are not.

# `detect_link`

Claims a Meetup group's link (`meetup.com/<group>/` or `/<group>/events/`, score 95: its feed has the end times the page's JSON-LD lacks), a pasted link that is a calendar (a `text/calendar` answer, score 100), a page that links calendar feeds (`<link rel="alternate" type="text/calendar">`, 90 each), or that is or embeds a Google Calendar, which is read through its public iCal address (80 each calendar, as one embed can show several).

Limitations: a Meetup group's feed is assumed from its address, not read from the page (it links none), so a private group or one with no feed fails when the feed is staged; only a `text/calendar` answer counts as a calendar file (a feed served as `text/plain` isn't recognised: choose the type by hand); a Google Calendar must be public for its iCal address to answer; a Google Calendar is read from the pasted link and the page's iframes and links.

# `event_attrs`

The attrs for `Bonfire.Gatherings.Events.create/1` from one `ICal.Event`, with where it came from: `{:ok, %{attrs:, url:, uid:, image:, ends_at:, recurring?:}}`, or `{:skip, :no_start}` (an event needs a start) or `{:skip, :past}` (it ended more than `past_days` days before `now`).

Options: `now` (a `DateTime`, default the current time) and `past_days` (default 15).

A recurring event (`RRULE`) is its first occurrence that hasn't ended, with the same length, and `recurring?: true`; none left is `{:skip, :past}`. A `DTEND` equal to the start is no end. `LOCATION` is the place (`Events.create/1` makes a link there the online address), `URL` the event's link and, only when there is none, `UID` is kept to find the event again. An all-day event starts at midnight UTC. `image` is the first `ATTACH` that is an image link.

Limitations: only the first occurrence is imported, not the series, and times with no time zone are taken as UTC. Alternative for a whole series: none yet.

# `materialize`

One job per staged event, for the importer: `identifiers` are the event's link or UID, and each job's `n` says which staged event it imports.

Events that ended before the days kept by the importer's own `past_days` setting (staging used the instance's) are left out, and said so in `skipped`. Limitation: the same days apply to every event of the import.

# `perform_import`

Creates one staged event as an event of the importer (`opts[:current_user]`), with `Bonfire.Gatherings.Events.create/1` and no boundary, so the importer's default event preset applies.

Limitation: it reads the event staged in the dir the job names, which must be one staging made.

# `refresh_minutes`

How often the calendar says it changes, in whole minutes (rounded up), from its `REFRESH-INTERVAL` (RFC 7986) or else `X-PUBLISHED-TTL`, or nil. Read from the file's text, as the parser doesn't keep either.

Limitation: only a duration of weeks, days, hours, minutes and seconds (eg. `PT1H`) is read.

# `stage`

Parses the `.ics` file at `path` and lists the events it would import, as one item `:events`, with a summary of the events it leaves out (no start, ended before the days kept by `Bonfire.Gatherings.CalendarFeed.past_days/1`, at the instance's value) and of the recurring ones, which come in as their next date only.

Limitations: a file that isn't a calendar is an error; the days kept are the instance's here, and the importer's own when the events are queued. Alternative for a calendar that is kept up to date: none yet, each import is a one-off.

# `stage_events`

Stages events that are already in the shape `event_attrs/2` gives (a list of `{:ok, event}` or `{:skip, reason}`), the way `stage/1` does after parsing a file: each event to its own file in a new staged dir, with the index, the `:events` item and the summary. For another source of events that comes in as these jobs (eg. `Bonfire.Gatherings.Import.Spektrix`), whose own `materialize/3` is this module's.

The "Download event images" option is offered when an event has an image, ticked when one is on a host in `expiring_image_hosts` (this module's config, subdomains included; only the staged image's own host is looked at, not where it redirects), or when `Bonfire.Files.RemoteMediaPresets` keeps a copy of public images (`:local_cache` or `:fasp_cache`; a FASP can't take an imported image, so the copy is stored here). Ticked, each image is queued on the remote media queue after its event is made; unticked, it stays a link to its origin. Limitation: the presets are asked once, at staging, for a JPEG image, not per image.

Options: `source` (the module that staged them, kept in the staged map), `refresh_minutes` and `name` (what the staged events come from, eg. the calendar's title; kept as `name` in the staged map when it isn't blank, else the map has no `name`). A skip reason other than `:no_start`, `:past` and `:cancelled` has no summary line. Limitation: an event is found again by its `url` (kept as its canonical link) or else its `uid` (kept in its `extra_info`).

# `sync_gone`

After a kept link is fetched again: hides the events of that link (as `synced_events/2` finds them) that start later than now and that the feed no longer lists, and shows again those it lists again that were hidden. Returns `{:ok, hidden}`.

A past event that left the feed isn't hidden (a feed often lists only what is coming), and a feed that lists no events hides nothing, as more likely broken than emptied. Limitation: an event is only found while it still has the record of its feed (`imported_from`).

# `synced_events`

The events of the person (`creator_id`) that came in from the feed at `link` with a sync or a kept link, as a map from the event's link (or its UID, when it has none) to `%{id:, version:, begins_at:, hidden?:}`.

Limitations: an event imported before the link was kept isn't in it (it has no record of the feed); a lookup of a JSON field narrowed by the creator, with no index.

# `update_staged_events`

Rewrites every event staged in `dir` with `fun` (staged event in, staged event out), and the version kept in the index with it, for a source whose events depend on what the person asked at import (eg. `Bonfire.Gatherings.Import.Spektrix`'s booking link). `dir` must be one staging made.

Limitations: the events are rewritten in place, so `fun` must give the same result when run again on its own output; the event's other index fields (`url`, `uid`, `ends_at`) aren't changed by it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
