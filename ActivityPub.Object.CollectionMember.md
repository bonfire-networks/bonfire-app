# `ActivityPub.Object.CollectionMember`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/object/collection_member.ex#L1)

Membership row backing `ActivityPub.GenericCollectionStore`: one per member of a lib-owned collection (e.g. an actor's `keyPackages`).

Each row carries both `object_id` (FK to the local `ap_object`, for joins/cascade/embedded rendering) and `object_ap_id` (the immutable URI, for cheap URI-only rendering and to hold a member referenced before it's resolved to a local row).

# `t`

```elixir
@type t() :: %ActivityPub.Object.CollectionMember{
  __meta__: term(),
  collection: term(),
  collection_id: term(),
  inserted_at: term(),
  object: term(),
  object_ap_id: term(),
  object_id: term()
}
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
