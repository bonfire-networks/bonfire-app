# `Bonfire.Geolocate.Acts.PrimaryGeolocation`
[🔗](https://github.com/bonfire-networks/bonfire_geolocate/blob/main/lib/acts/primary_geolocation_act.ex#L1)

Makes a place and sets it as the object's primary geolocation. The place is inserted by `Bonfire.Ecto.Acts.Work` in the same transaction as the object, so an object that fails to be created leaves no place behind. A name or address is geocoded here, before the transaction.

Epic Options:
  * `:current_user` - the creator of the place.

Act Options:
  * `:on` - key in assigns to find the changeset, required.
  * `:attrs` - epic options key to find the attributes at, default: `:post_attrs`. The place is their `:place`: a name or address, or a map of `Bonfire.Geolocate.Geolocation` attrs (eg. from `Bonfire.Geolocate.Geolocations.ap_attrs/1`).

# `put_place`

Puts the place (a name or address, or a map of `Bonfire.Geolocate.Geolocation` attrs) on the changeset as its primary geolocation, to be inserted with it.

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
