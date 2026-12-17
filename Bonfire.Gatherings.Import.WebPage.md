# `Bonfire.Gatherings.Import.WebPage`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/import/web_page.ex#L1)

A web page that describes its events with schema.org JSON-LD (`Event`, `MusicEvent`, `TheaterEvent`…) as an import source: each event on the page comes in as an event.

It is staged from the page's link, which is unfurled as any link in a post is (`Bonfire.Files.Media.unfurl/2`), and the `Event` items of its `json_ld` are the events. The staged events are the ones `Bonfire.Gatherings.Import.ICal` imports, with the same job, the same rules for what is left out, and the same sync, so only staging is here.

Limitations: only what the page's JSON-LD says is read (a page that lists events only in its text has none), and a page that builds its JSON-LD with JavaScript isn't read. Alternative for a calendar that has an iCal feed: `Bonfire.Gatherings.Import.ICal`.

# `author_for`

The user a page's event belongs to, when the page can be matched to one, else `nil` (the caller's fallback applies: the importer, or the service actor for a link in a post).

In this order: an actor already known here by the event's `organizer` link (its `url`, or one of its `sameAs`), found by lookup only (`Bonfire.Me.Users.by_canonical_uri/1`), so a page can't make this instance fetch an address; else a user with a verified link on the page's host (`Bonfire.Social.Graph.Aliases.users_with_verified_link_on_host/1`). Only verified matches count: a link a user only wrote on their profile doesn't.

Limitations: an organizer that is a local profile address isn't matched by its link; when several users have a verified link on the host, the first found is the author; the host's links are read with no index.

# `detect_link`

Claims a pasted link whose page holds at least one schema.org `Event` in its JSON-LD (score 50, below a calendar feed, which has an end, a place and recurrence the JSON-LD may lack).

Limitation: only the pasted page is read, not the pages it links to.

# `event_attrs`

The attrs for `Bonfire.Gatherings.Events.create/1` from one JSON-LD event, with where it came from: `{:ok, %{attrs:, url:, uid:, image:, version:, ends_at:, recurring?:}}`, as `Bonfire.Gatherings.Import.ICal.event_attrs/2` gives for a `VEVENT`, or `{:skip, reason}` with `:no_start` (an event needs a start), `:cancelled` (its `eventStatus`) or `:past` (it ended more than `past_days` days before `now`).

Options: `now` (a `DateTime`, default the current time) and `past_days` (default 15).

`name` is the name, `description` the body, `startDate` and `endDate` the time (an end that isn't after the start is no end), `location` the place (its name, then its address, as text), `url` the event's link, kept as its canonical link, and `offers`' first `url` (else `url`) its participation link. `image` is the first image link. Limitations: times are taken in the offset they give, or as UTC when they give none, and no time zone is kept; an event with no `url` has no link to be found again by, so importing it twice duplicates it; the description is used as given, not converted from HTML or Markdown. Alternative for a calendar with a feed: `Bonfire.Gatherings.Import.ICal`.

# `event_from_link`

The event for a link to an event page shared in a post, from the metadata unfurl got for the page (`meta`): `{:ok, event}` when its JSON-LD holds exactly one event with a start that isn't cancelled or long past, else `nil` (the link stays a link preview).

The event is found by its link (kept as its canonical link) so a second post of the link reuses it, else made as the instance's service actor, not the poster (`current_user` is not the author), public as the page is, with no RSVP box (it is marked `made_from_link` in its `info`). Its ticket link stays as its participation link.

Limitations: the page's image isn't attached; an event made here is published to the service actor's own feed as well as the public ones; a page with several events is not one (import it instead).

# `events_in`

The `Event` items (and the schema.org subtypes of it that are something one goes to, eg. `MusicEvent`) in the JSON-LD of a page, as unfurl keeps it in the page's metadata (`json_ld`, or the metadata of a saved link, with string keys): a list of items, or one, with items that may be inside a `@graph`, or in the `itemListElement` of an `ItemList` (a `ListItem`'s `item`, or an element that is itself an event).

Limitations: an `ItemList` often holds only the featured events of a page, not all of them; an item that a `ListItem` gives only as a link isn't followed;an `EventSeries`, which holds no date of its own, is not an event here; a type given as a link (`https://schema.org/Event`) isn't matched. Alternative for any structured data: none.

# `materialize`

# `stage_link`

Stages the events in the JSON-LD of the page at `link`, as one item `:events`. An event that has no start, is cancelled, or ended more than the instance's `past_days` ago is left out and said so.

Option `unfurled:` (what `Bonfire.Common.Import.detect_link/2` unfurled for the link) is used instead of fetching and unfurling the page again.

The staged `name` is the page's title (its `<title>`, else its `og:title`), when it has one.

Limitations: a page with no event is an error, not an empty import; the link is fetched as a link in a post is, so a page that refuses it, or an ActivityPub object, has no events here.

# `sync_gone`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
