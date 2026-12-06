# `Bonfire.Federate.ActivityPub.Peered`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/peer/peered.ex#L1)

Federated actors or objects
Context for `Bonfire.Data.ActivityPub.Peered`

Since `Peered` is a mixin whose `id` is the object's pointer id, associations injected via config (in `config/bonfire_data.exs`) that key on that id apply to the host — e.g. `:encircles` (circle memberships, where `Encircle.subject_id == id`) resolves to the objects's memberships, used when an actor/instance is silenced or ghosted into a circle.

# `actor_allowlisted?`

# `actor_blocked?`

# `filter_by_origin`

Filters a query of pointable objects by federation origin, via the `Peered` mixin (whose `id` is the
object's pointer id): `:local` keeps objects with no `Peered` row, `:remote` keeps those with one,
`:all`/`nil` is a no-op. The query must have a `:main_object` named binding (the convention for the
object table). Users have their own variant (`Bonfire.Me.Users.Queries`) since locality lives on
`character.peered`, but the local/remote semantics are shared here.

# `get`

# `get_by_uid`

# `get_by_uri`

# `get_canonical_uri`

# `get_or_nil`

Returns `%Peered{}` if resolvable, otherwise `nil`. Used to preload once before block+allowlist checks. Prefers a `Peered` pre-resolved for the whole recipient set (`opts[:resolved][:peered_by_urls]`, built by `BoundariesMRF.filter/2`) to avoid per-actor n+1.

# `list`

# `list_by_canonical_uris`

Batch-load `Peered` records for a list of canonical URIs (to pre-resolve recipients and avoid n+1 in the MRF filter).

# `list_by_uids`

Batch-load `Peered` records (with their `peer`) for a list of ids, as `get_by_uid/1` loads one.

# `save_canonical_uri`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
