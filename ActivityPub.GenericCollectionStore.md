# `ActivityPub.GenericCollectionStore`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/generic_collection_store.ex#L1)

The fallback backing store for ActivityPub collections that the lib itself owns, i.e. AP-native collections with no host-domain home, such as an actor's `keyPackages` (per the MLS-over-AP spec).

Used when no adapter claims a collection via `ActivityPub.Federator.Adapter.collection_items/2`.
Collections projected from host data (outbox/followers/…) do *not* use this; they're served by the adapter callback.

Design: the collection's **identity/metadata** is a normal cached `ap_object` (rarely changes), while **membership** lives in `ap_collection_member` and is read fresh/uncached so single-use consumption (e.g. a consumed key package) is reflected immediately. Members are loaded for embedded rendering via `ActivityPub.Object.get_cached/1` (objects cached once, by id).

# `add_member`

Add `object` (an `%Object{}`, an ap_id URI, or a map with an `"id"`) to `collection`. Idempotent.

Records the local FK (`object_id`) when the member is a materialised `ap_object`, and always the
URI (`object_ap_id`). Membership itself is uncached, so no cache to bust.

# `get_or_create_collection`

Get (or lazily create) the Collection `ap_object` identified by `(type, uuid)`, owned by `owner_ap_id` (its `attributedTo`). Idempotent.

Options: `ordered: true` for an `OrderedCollection`, `order_type:` for an explicit FEP-1985 `orderType`, `local:` (default `true`).

# `member_ap_ids`

Fresh, ordered list of member ap_ids (URIs) — the URI-only fast path, no object loads. Supports `limit:`/`offset:`.

# `member_count`

Count of members (for `totalItems`).

# `member_objects`

Fresh, ordered list of member objects (embedded rendering): member ap_ids then a single batched `Object.list_cached/2` (no n+1).

# `remove_member`

Remove the member with the given ap_id (URI) from `collection`. Idempotent.

# `remove_object_everywhere`

Remove an object from *every* lib-owned collection it belongs to, by ap_id.

Called on `Delete`: since `Object.delete/1` tombstones (keeps the row) rather than hard-deleting,
the FK `ON DELETE CASCADE` doesn't fire, so we prune memberships explicitly.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
