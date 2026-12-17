# `Bonfire.Gatherings.Import.Eventbrite`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/import/eventbrite.ex#L1)

An Eventbrite organiser as an import source: each of its upcoming events comes in as an event.

It is staged from the organiser's link (`https://www.eventbrite.co.uk/o/<slug>-<id>` or `/o/<id>`, on any Eventbrite country domain) or just its id, with requests to the API Eventbrite's own website uses (no key), one for each page of 50 events. The staged events are the ones `Bonfire.Gatherings.Import.ICal` imports, with the same job, the same rules for what is left out, and the same sync, so only staging is here.

An event is found again by its Eventbrite link, kept as its participation link. Limitations: the API is undocumented, so Eventbrite can change or block it without notice (the import then stops with an error saying so), and Eventbrite's terms of use are not checked here; the official API needs an OAuth token, so it isn't used; a single event's link isn't staged here, but by the web page source.

# `detect_link`

Claims a pasted link that is an Eventbrite organiser's (`/o/<slug>-<id>` or `/o/<id>` on an Eventbrite domain, score 95), by its address alone: nothing is fetched here.

Limitations: an organiser id alone, an event's link, and a page that only links to or mentions Eventbrite are never guessed (choose the type and give the id, or paste the organiser's link); a venue's own page that embeds Eventbrite tickets isn't recognised.

# `materialize`

# `stage_link`

Stages the organiser at `link` (its Eventbrite link or its id), as one item `:events`, counting events, with every page of its live events read. An event that ended more than the instance's `past_days` ago is left out and said so. An event with a venue has the venue's address as its place, an online one has none.

The staged `name` is the organiser's, from one more request to its own endpoint (`/api/v3/organizers/<id>/`); when that fails or has no name, there is no `name` and the events are staged as they are.

Limitations: a link that isn't an Eventbrite organiser's is an error, and so is an answer that isn't the expected JSON (eg. when Eventbrite blocks the request); the pages are read one after the other, up to the `max_pages` of this module's config (default 100, so 5000 events; events past it are left out without a warning); only the website's API is used, so it can stop working without notice. Alternative for one event: paste its link, the web page source reads it.

# `sync_gone`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
