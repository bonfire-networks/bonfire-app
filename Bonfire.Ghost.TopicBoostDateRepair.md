# `Bonfire.Ghost.TopicBoostDateRepair`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/topic_boost_date_repair.ex#L1)

Previews and repairs category boosts whose IDs make imported Ghost articles appear newer than their publication dates.

Repairs are intentionally manifest-driven. A preview records the exact scope and old/new IDs; applying or rolling back revalidates every row against that scope inside a transaction before changing a pointer ID.

# `apply`

Applies a previously generated manifest after revalidating every candidate.

Updating the shared pointer ID cascades to its related edge, activity, ACL, and feed rows without running federation, notifications, or live push.

# `decode_manifest`

Decodes a manifest JSON document.

# `encode_manifest!`

Encodes a manifest as stable, human-readable JSON.

# `preview`

Builds a repair manifest for one exact topic, Ghost URL prefix, and import author.

This function is read-only.

# `rollback`

Rolls back a previously applied manifest after revalidating every candidate.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
