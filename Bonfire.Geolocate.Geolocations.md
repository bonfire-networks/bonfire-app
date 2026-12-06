# `Bonfire.Geolocate.Geolocations`
[🔗](https://github.com/bonfire-networks/bonfire_geolocate/blob/main/lib/geolocations.ex#L6)

# `ap_attrs`

The attrs of a geolocation read from an AS2 `Place`: name, summary, latitude, longitude and `geojson:hasGeometry`.

# `ap_publish_activity`

# `ap_receive_activity`

# `bounds_around`

The box that holds the circle of `km` around a point, as a map takes it to fit its view: `[[south, west], [north, east]]` in degrees (a degree of longitude is shorter away from the equator, and the box is held to the globe). Nil for something that is not a point and a radius.

    iex> Bonfire.Geolocate.Geolocations.bounds_around(0, 0, 111.195)
    [[-1.0, -1.0], [1.0, 1.0]]

# `create`

```elixir
@spec create(any(), attrs :: map()) ::
  {:ok, Bonfire.Geolocate.Geolocation.t()} | {:error, Changeset.t()}
```

# `create`

# `cursor`

# `extract_coordinates`

# `extract_geojson_geometry`

# `federation_module`

# `indexing_object_format`

# `many`

Retrieves a list of geolocations by arbitrary filters.
Used by:
* Various parts of the codebase that need to query for geolocations (inc. tests)

# `many!`

# `many_paginated`

# `one`

Retrieves a single geolocation by arbitrary filters.
Used by:
* GraphQL Item queries
* ActivityPub integration
* Various parts of the codebase that need to query for geolocations (inc. tests)

# `populate_coordinates`

# `resolve_mappable_address`

# `search`

# `soft_delete`

```elixir
@spec soft_delete(Bonfire.Geolocate.Geolocation.t(), any()) ::
  {:ok, Bonfire.Geolocate.Geolocation.t()} | {:error, Changeset.t()}
```

# `test_cursor`

# `thing_add_location`

# `update`

```elixir
@spec update(any(), Bonfire.Geolocate.Geolocation.t(), attrs :: map()) ::
  {:ok, Bonfire.Geolocate.Geolocation.t()} | {:error, Changeset.t()}
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
