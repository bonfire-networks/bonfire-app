# `Bonfire.Gatherings.APActivityEvents`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/apactivity_events/apactivity_events.ex#L2)

Deprecated, until the native refactor: events stored as APActivities, from before `Bonfire.Gatherings.Events` claimed the `Event` type (moved here from `bonfire_social` as it was). Native events are listed by `Bonfire.Gatherings.Events.list_upcoming/1`.

Context for event objects (ActivityStreams `Event`, e.g. federated from Mobilizon/Gancio).

Owns the event feed entry point and the pure ActivityStreams accessors/parsers shared by the UI (the `/events` page, the agenda preview, and the full event card). Display concerns (labels, icons, colours, formatting) stay in the UI layer; the FEP-8a8e category vocabulary lives in `Bonfire.Gatherings.EventCategories`.

Events are backed by `Bonfire.Data.Social.APActivity` rows whose `json` column holds the AS2 `Event`. The `:events` feed preset (see `runtime_config.ex`) and its "Events Feed" preload rule already SQL-load that object (incl. `json`) and the subject, so callers should go through `feed/1` rather than querying `APActivity` directly.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
