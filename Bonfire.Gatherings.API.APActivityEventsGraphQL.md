# `Bonfire.Gatherings.API.APActivityEventsGraphQL`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/api/events_api_graphql.ex#L5)

Events API fields/endpoints for GraphQL. Deprecated: its `event` type reads events stored as APActivities (their AS2 json), so not native `Bonfire.Gatherings.Event`s; to be replaced by an events GraphQL API in `bonfire_gatherings` reading the mixins, and kept as the fallback for when gatherings is not enabled.

# `get_event`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
