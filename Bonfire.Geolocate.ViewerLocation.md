# `Bonfire.Geolocate.ViewerLocation`
[🔗](https://github.com/bonfire-networks/bonfire_geolocate/blob/main/lib/viewer_location.ex#L1)

Where the viewer is, for things like the "nearby" feed filter.

In order: the user's location setting (`[Bonfire.Geolocate, :location]`, per user, cascading from the instance), then the profile's own `location` text. The setting holds coordinates as `"lat,long"` rounded to about 100 m (3 decimals), or, when set by hand for the weather widget, a place name to geocode. The profile's location is only read, never written; a location detected by the browser is saved to the setting only.

Geocoding a place name calls an outside service (`Bonfire.Geolocate.Geocode`), so it only happens when the setting has no coordinates, and callers should keep the result rather than call this on each render or query.

# `format`

Coordinates as the string the setting holds, rounded to 3 decimals (about 110 m).

# `parse`

Reads coordinates from `"lat,long"`, or returns nil for text and out-of-range numbers.

    iex> Bonfire.Geolocate.ViewerLocation.parse("50.432,-3.684")
    %{lat: 50.432, long: -3.684}
    iex> Bonfire.Geolocate.ViewerLocation.parse("Totnes")
    nil

# `resolve`

The viewer's location as `%{lat, long, source: :setting | :profile}`, or nil when there is none.

Options: `:geocode`, a function from text to `{:ok, %{lat: _, lon: _}}` or an error (default `Bonfire.Geolocate.Geocode.coordinates/1`).

# `save`

Saves a location to the user's location setting (rounded), and returns it. The place's name, if known (eg. a city, or the profile's text), is kept in a setting of its own beside it, so showing it costs nothing later; a save without a name clears the old one, which would belong to another place.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
