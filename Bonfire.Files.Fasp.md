# `Bonfire.Files.Fasp`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/fasp.ex#L2)

Which FASP stores a media: the media side of the FASP glue. The FASP side (the peers, their order, the cache of calls to them) is `Bonfire.Fasp.Client` in bonfire_fasp, reached through `Bonfire.Common.Utils.maybe_apply/3`, so there is no provider when bonfire_fasp is off or absent.

# `check_hold`

Reads the provider's status of a `hold` and saves it: the on-demand check (there is no poll job; the provider's webhooks, `receive_hook/2`, set the status without a call).

- `:ok` and `:rejected` are final: the hold is returned as it is, with no call.
- `:enqueued`: asks the provider once (`Fasp.Media.Client.media/2`, not cached here, the caller's cache is the debounce). The answer `:ok` makes the hold `:ok`; `:rejected` makes it `:rejected`, with the reason's `code` as `reason_code`; `:enqueued`, `:processing` or a status we don't know (a warning is logged) leave it `:enqueued`.
- A call that fails (an error, an unsigned answer, a timeout, a peer that is gone) writes nothing and returns the hold.

Returns `{:ok, hold}` with the hold as it is now. Limits: a final status is never checked again, so a file the provider later loses stays `:ok`; the 401 of a provider that lost our registration is not marked here (`Bonfire.Fasp.Client.cached_capability_call/3` marks it, this call is not wrapped in it); two checks at the same moment can both call the provider. Alternative: a background job per hold, not built.

# `hold_for`

The hold of a media (the one found first when a provider held it twice, which is not designed), or `nil`. Limits: a media a provider holds twice answers for one of them only.

# `locator_id`

The `id` of the locator of a `hold`'s file (see `Bonfire.Files.FaspStorage`): `<Peer id>/<request_id>`, so the provider is known from the id alone, and a `request_id` that two providers issue is not confused.

Limits: a locator whose id is only the `request_id` is not supported (none was ever stored); a `request_id` must not make the id longer than the locator's column allows.

# `provider_for`

The FASP that stores a media of `content_type` (its stored row, a `Bonfire.Fasp.Client.PeerProvider`, whose `id` is the AP Peer's id), or `nil`: the first of the FASPs with `rms` enabled, in the admin's order, whose `features` list the type. A FASP whose `features` can't be read (the call failed, or it lists no content types) counts as accepting any type, in its place; one whose list leaves the type out is skipped. The exception is a failure by 401: the FASP has no record of this instance (eg. it lost our registration), so it is skipped, and it is marked as such (`Bonfire.Fasp.Client.mark_unrecognised/1`), which also takes it out of the list of FASPs with `rms`. Limitation: only the answer 401 skips a FASP, a timeout or any other status still counts as "accepts any type". With none the media is stored on this instance.

The `features` of a FASP are cached (`Bonfire.Fasp.Client.cached_capability_call/3`).

# `public_url`

The URL at which the provider serves the media of a hold (given as the hold, or the id of its locator, `locator_id/1`), signed by us (`Fasp.Media.PublicUrl.build/4`), or `nil`: no hold has that id, its media has no extension listed for its type (`Bonfire.Files.MimeTypes.canonical_extension/1`), the provider is gone, or its namespace can't be had.

The extension is the media's own, so the provider keeps its type. The namespace is asked once per provider and hour (`Bonfire.Fasp.Client.cached_capability_call/3`), the signature is computed here.

Limits: it does not check the hold's `status`, a caller that has none (`Bonfire.Files.FaspStorage`, which is given only a locator's id) leaves that to whoever set the locator; the provider is not asked whether it still has the file; an id that is only a `request_id` (no Peer id before it) gives `nil`, as there is no telling which provider it is of. Alternative: `check_hold/1` for the status.

# `receive_hook`

Applies a webhook the provider `peer` (the verified `Fasp.Peer` that sent it) posted to us, given as its raw JSON `body`: the push counterpart of `check_hold/1`.

The body's `hook` decides, not the URL it came to. The hold is found by the peer's id and the payload's `id` (the hold's `request_id`; an integer is read as its string), so a provider can only change its own holds. When that hold is `:enqueued`, `create` makes it `:ok` and gives its media the locator file, and `reject` makes it `:rejected` with the reason's `code` and applies the fallback, exactly as `check_hold/1` does for those answers; the provider is not called.

Returns `:ok` for every well-formed hook, including one for a hold we don't have (eg. its media was deleted), a hold that is already final (left as it is), a `delete` hook (not acted on, logged: a hold whose file the provider removed stays as it is) and an unknown hook (logged), as the provider rolls its store back on any other answer. Returns `{:error, :invalid}` for a body that is not a JSON object with a `hook` and a `data` object that has an `id`.

Limits: a `create` or `reject` for a hold that is `:ok` or `:rejected` is ignored, so a provider can't change a final status (nor correct a wrong one); the payload's `status` is not read, the hook's name is; two hooks at the same moment for one hold can both apply. Alternative: `check_hold/1` asks the provider for the status.

# `supports_kind?`

Whether some FASP with `rms` enabled could store media of a kind (`:image`, `:video`, `:audio` or `:document`, as `Bonfire.Files.RemoteMediaPresets.kind/1` gives): one of them lists a content type of that kind, or lists none, or its `features` can't be read. A FASP that answers 401 to `features` (it does not know this instance, see `provider_for/1`) does not count.

This is only a first answer, per kind: a FASP listing `image/png` makes it true for `:image` although it would refuse `image/webp`. Use `provider_for/1` with the media's content type to know which FASP stores one media.

It reads the cached `features` of each FASP in turn, so it makes one request per FASP when the cache is empty.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
