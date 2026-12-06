# `Bonfire.Geolocate.FeedFilters`
[🔗](https://github.com/bonfire-networks/bonfire_geolocate/blob/main/lib/feed_filters.ex#L1)

Narrows a feed to things whose place (the `primary_geolocation` mixin, eg. of an event) is within a radius of a point: `nearby: %{lat: .., long: .., km: .., include_no_place: true}`.

Things with no place are included unless `include_no_place` is false, as an online or global event has none (no `VirtualLocation` is stored yet).

`within_bounds: %{south: .., west: .., north: .., east: ..}` (degrees) narrows it to things whose place is inside a box, as a map reports the area in view (west and east may lie past 180, and a box over the antimeridian takes both sides of it); things with no place are left out. `within_bounds: %{has_place: true}` takes only the things that have a place, wherever.

Lives here rather than in the feed loader because a geolocation is this extension's. The key is declared as a field on `Bonfire.Social.FeedFilters` from this extension's config, and this module applies it; `Bonfire.Common.FeedFilterModule` explains why the two halves are declared in different places.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
