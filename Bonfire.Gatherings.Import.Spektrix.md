# `Bonfire.Gatherings.Import.Spektrix`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/import/spektrix.ex#L1)

A venue that sells its tickets with Spektrix as an import source: each showing (an "instance" of one of its events, as a cinema shows a film many times) comes in as an event.

It is staged from the venue's Spektrix link (`https://system.spektrix.com/<client>`) or just its client name, with two requests to Spektrix's public API (no key): the venue's events, for what each is (name, text, place, image, how long it lasts), and its showings from some days ago on, for when. The staged events are the ones `Bonfire.Gatherings.Import.ICal` imports, with the same job, the same rules for what is left out, and the same sync, so only staging is here.

A showing is found again by its API address, kept as its UID (not as a link: the venue's own ticket address isn't in the API). Limitations: the client name isn't always in a venue's own links (Dartington's tickets are on its own domain), so a person may have to type it; a showing links to book it only when the venue gives a web address for its event or the person gives the venue's ticket site when importing (see `materialize/3`).

# `booking_site`

Checks the optional ticket site of a venue: `{:ok, nil}` when empty, `{:ok, address}` (without a closing slash) for a web address, else an error with a message for the person. Used by `materialize/3` and by the import page before it queues anything. Limitation: only the shape of the address is checked, not that it answers.

# `detect_link`

Claims a pasted link that is a Spektrix address (`https://system.spektrix.com/<client>`, score 95), or a page with one in an iframe, a link or an image (a venue's own page shows its images from `system.spektrix.com/<client>/files/`). Several clients on a page give one match each. A client name alone, or a page that only mentions Spektrix, is never guessed.

Limitation: a venue whose page shows no image, link or embed from Spektrix isn't recognised: paste the Spektrix link or choose the type and type the client name. Images are read only from `<img src>` (not `srcset` or CSS backgrounds).

# `materialize`

Imports the picked showings as `Bonfire.Gatherings.Import.ICal.materialize/3` does, each with its link to book it (the participation link, on which people go to the venue's site, and here say Interested or Not interested). In this order: the event's own `webUrl` when the venue fills it; else `<booking_site>/ChooseSeats/<showing id>` when `opts` has a `booking_site:` (the address of the venue's ticket site, eg. `https://ticket.dartington.org`); else none, and the showing takes full RSVPs here.

Limitations: the `ChooseSeats` form is the one Dartington's own page uses, not something Spektrix documents, so another venue's ticket site may not take it; a booking site that isn't a web address is an error, and nothing is queued; a staged import imported again with another booking site rewrites its staged showings, so it takes the latest.

# `stage_link`

Stages the venue at `link` (its Spektrix link or its client name), as one item `:events`, counting showings. A showing that is cancelled, and one that ended more than the instance's `past_days` ago, are left out and said so.

The showing's link to book it isn't worked out here but when it is imported (see `materialize/3`), so the staged showing keeps its event's `webUrl` and its own id.

When the link was found on a page (`opts` has `page_unfurled:`, what unfurl read from the pasted page, else `unfurled:`, as `Bonfire.Common.Import.detect_link/2` gives them), the staged map has `booking_site:`, the scheme and host of the first link on the page shaped like `/EventAvailability?EventId=…`, which is the path of Spektrix's own booking pages (eg. `https://ticket.dartington.org`). The picker shows it as the booking site's value, to keep, change or clear. Without such a link there is no `booking_site`.

Limitations: a link that isn't on Spektrix, or a client Spektrix doesn't know, is an error; the showings from `past_days` ago on are all read in one go; the booking site is only found from a page unfurled with `collect_links: true`, and only the first such link counts (a page that sells on several hosts gets the first); it is a guess from the page, not checked against Spektrix.

# `sync_gone`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
