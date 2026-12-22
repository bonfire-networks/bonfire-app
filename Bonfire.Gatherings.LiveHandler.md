# `Bonfire.Gatherings.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/web/live_handler.ex#L1)

`create_event` from the composer, as `Bonfire.Poll.LiveHandler` handles `create_poll`.

# `handle_event`

# `refresh_answered`

Reloads the viewer's answer and the counts on an event's RSVP block, once the organiser elsewhere answered their request to attend. Three queries per block.

# `refresh_lists`

Reloads the counts and the organiser's lists on an event's RSVP block, after a request to attend is approved.

# `sigil_p`
*macro* 

# `update_many`

Batch preload for the RSVP blocks on a page (one per event shown as the page's main object): the viewer's answer for all of them in one query, the counts for all in one query, and, only for the main object's own organiser, the list of answers.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
