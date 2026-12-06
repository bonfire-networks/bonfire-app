# `Bonfire.Geolocate.RuntimeConfig`
[🔗](https://github.com/bonfire-networks/bonfire_geolocate/blob/main/lib/runtime_config.ex#L1)

# `config`

# `config_module`

# `maps_backend`

The maps backend, from `MAPS_BACKEND` and `MAPBOX_API_KEY`, as `{backend, mapbox_api_key}`: `openfreemap` (the default: a server of map styles, `MAP_STYLES_URL`), `mapbox` (needs a key, which only then reaches the browser), or `none`. `mapbox` without a key, or an unknown value, warns and uses `openfreemap`.

    iex> maps_backend(nil, "pk.abc")
    {:openfreemap, nil}

    iex> maps_backend("mapbox", "pk.abc")
    {:mapbox, "pk.abc"}

    iex> maps_backend("mapbox", nil)
    {:openfreemap, nil}

    iex> maps_backend("none", "pk.abc")
    {:none, nil}

    iex> maps_backend("tomtom", nil)
    {:openfreemap, nil}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
