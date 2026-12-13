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

Only `:public` media goes to a FASP: a FASP stores its copy under a public URL and refuses a non-public object. So for the `:direct` and `:non_public` scopes, a knob of `:fasp_cache` gives `:local_cache`, with or without a provider, and no provider is asked. There is no way to send non-public media to a FASP; keep it here, or load it from the origin with the `:origin` knob.

For the `:public` scope, when the knob gives `:fasp_cache`, the FASP for the row's exact content type is asked (`Bonfire.Files.Fasp.provider_for/1`); if none takes it, the row goes where the `fallback_<kind>` knob says: `:local_cache` (the default) or `:origin`. This asks the FASPs' (cached) features, so it is not free on a cold cache. It only says whether some FASP takes the type, not which: use `Bonfire.Files.Fasp.provider_for/1` for the FASP itself. The fallback is for the kind, whatever the type, and it is not used for the other scopes (they are kept here).

The `max_size_<kind>` knob (a whole number of megabytes, as the upload limits are, or `:none` for no limit, the default) loads from the origin any row of that kind that would be cached (`:local_cache` or `:fasp_cache`), in every scope, when its declared size (`metadata["size"]`, in bytes) is above it (converted with `Bonfire.Files.normalise_size/2`); no FASP is asked for it. Only a size the origin declared as a number counts: a row with no size, or one that is not a number, is not limited here (`Bonfire.Files.cache_remote/2` still refuses a declared size above the limit of the file's definition). A row the knob already loads from the origin stays there.

# `effective`

Effective value of every knob: the preset, then the stored values.

# `effective`

Effective value of one knob.

# `fallback`

Where a row goes when the provider that was to store it can't: the `fallback_<kind>` knob of its kind, `:local_cache` or `:origin`. A row with no kind (a link preview) is `:origin`.

This is the knob alone: it does not look at the scope or at the max size, which `decision/2` already applied when it chose the provider.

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
