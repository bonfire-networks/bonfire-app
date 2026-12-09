# `Bonfire.Files.RemoteMediaPresets`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/remote_media_presets.ex#L1)

Where the media of other servers is kept, as a consumer of `Bonfire.Common.Settings.Calm` (as `Bonfire.Common.ObanPresets` is).

The one stored choice is the preset (`:default`, `:origin`, `:private`, `:all`, `:custom`). Under it, a knob for each scope and kind, `<scope>_<kind>`:

- scopes: `direct` (a message), `non_public` (a post that is not public), `public`
- kinds: `image`, `video`, `audio`, `document`
- values: `:origin` (loaded from where it was posted), `:local_cache` (stored on this instance), `:fasp_cache` (stored by a FASP, which a knob does not name: it is chosen per item from those that support it)

An item to be cached (`:local_cache` or `:fasp_cache`) shows as a link to its origin until it is stored (see `Bonfire.Files.RemoteMedia.pending?/1`).

The baseline is worked out when it is read: private media (`direct_*`, `non_public_*`) is kept here, and public media is stored by a FASP if one supports that kind, else loaded from its origin.

# `current_overrides`

The sparse knob values currently stored (from the instance setting / Config).

# `current_preset`

The currently-configured preset (from the instance setting / Config), default `:default`.

# `decision`

Where the file of a Media row, in a scope (`:direct`, `:non_public` or `:public`), is kept: `:origin`, `:local_cache` or `:fasp_cache`. A row with no kind (a link preview) and an unknown scope are loaded from the origin.

# `effective`

Effective value of every knob: the preset, then the stored values.

# `effective`

Effective value of one knob.

# `kind`

The kind of a Media row, from its media type: `:image`, `:video`, `:audio`, or `:document` for any other type that has a definition. Nil for a link preview (`link`, `video/embed`...) and for no type.

# `kinds`

The kinds of media a knob is for.

# `scope`

The scope of an object's media, from what its card already holds: a Message is `:direct`; otherwise `:public` when its loaded boundary names the public preset, else `:non_public`. With no boundary loaded (nil, or `:skip_boundary_preload`) or none with a preset, `:public`: the media loads from its origin as before.

# `scopes`

The scopes a knob is for.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
