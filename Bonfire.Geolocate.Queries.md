# `Bonfire.Geolocate.Queries`
[🔗](https://github.com/bonfire-networks/bonfire_geolocate/blob/main/lib/geolocation_queries.ex#L2)

# `filter`

# `join_to`

# `queries`

# `query`

# `query`

# `within_box`

A `where` condition: the geolocation joined as `binding` is inside the box `{south, west, north, east}` (degrees, with west not past east: a box over the antimeridian is two, see `Bonfire.Geolocate.FeedFilters`).

Two tests: the box, densified so its edges along the parallels stay on them when measured as a geography, against `geom::geography` with `&&`, which the `geom::geography` spatial index serves; then the exact test on the plane (`ST_Intersects`), which is what the map shows (a box of latitudes and longitudes), as the geography test is only for the index.

# `within_meters`

A `where` condition: the geolocation joined as `binding` is within `meters` of `point` (a `%Geo.Point{}`, longitude first, as points are stored), measured as a geography, which the `geom::geography` spatial index serves. Used by `near_point` here and the nearby feed filter (`Bonfire.Geolocate.FeedFilters`).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
