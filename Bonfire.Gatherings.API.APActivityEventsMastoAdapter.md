# `Bonfire.Gatherings.API.APActivityEventsMastoAdapter`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/api/graphql_masto_events_adapter.ex#L5)

Mastodon-compatible Events API adapter using GraphQL.

Deprecated: it reads only events stored as APActivities, so not native `Bonfire.Gatherings.Event`s. To be replaced by an adapter in `bonfire_gatherings` in front of its events GraphQL API, and kept as the fallback for when gatherings is not enabled.

Transforms Bonfire event activities (APActivity with Event in json)
into Mastodon Status format with Event attachments.

Implements:
- GET /api/v1-bonfire/timelines/events
- GET /api/v1-bonfire/accounts/:id/events
- GET /api/v1-bonfire/events/:id

# `build_event_status`

# `event_to_masto_status`

Transform a GraphQL Event object into Mastodon Status + Event format.
The event parameter is already an Event object from GraphQL with extracted fields.

Reuses the status building logic from Bonfire.API.MastoCompat.Mappers.Status
and adds the event attachment.

# `get_event`

Get a single event by ID.

# `graphql`

# `list_events`

List events for Mastodon API events timeline.

# `list_user_events`

# `liveql`

# `show_event`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
