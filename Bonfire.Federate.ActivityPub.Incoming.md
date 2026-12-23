# `Bonfire.Federate.ActivityPub.Incoming`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/adapter/incoming.ex#L1)

# `link_and_tag`

Ties an incoming AP object to the record just created for it, THEN tags that record (which files it into any groups among the tags, and auto-boosts them).

For handlers that run no epic, and so get neither ordering for free. The order is the whole point: the group's auto-boost federates an `Announce` that resolves the boosted object through its AP object, so tagging first means the boost is published while nothing is linked yet, `Boosts.ap_publish_activity/3` finds no AP object, and the group relays nothing — silently, since a local boost is still created and everything looks filed from the inside.

Epic-based handlers get the same ordering from `Bonfire.Social.Acts.Federate` (which links) running before `Bonfire.Tags.Acts.AutoBoost`.

# `link_ap_object`

Links an INCOMING AP object to the local object created from it: the `Peered` canonical URI, and the pointer on the `ap_object` row.

Called from two places on purpose, and it is the same work either way. `Bonfire.Social.Acts.Federate` calls it INSIDE the creation epic, so later acts in that epic can resolve the object and federate it: that is what lets a group relay a post it has just accepted, and a remote post mentioning a local category be boosted into it. `receive_object/…` calls it afterwards for everything that never runs an epic (media, unrecognised activities), where it is the only link there is.

The second call in an ingest costs a map lookup rather than two writes: both happen in the same process, so what has already been linked is remembered there.

Limitations: the pointer goes on the object's `ap_object` row, found by its struct id, else by its AP id (a cached lookup); the activity's row (`opts[:activity]`) gets it only when the object has no row. Only for an object we already held (`opts[:held?]`) does it check whether another row has `pointer_id`: the object's row takes it from its own `Create`'s row, and from no other. Otherwise the unique index refuses a second row, and the failed update is logged, not returned.

# `no_federation_module_match`

# `receive_activity`

# `receive_activity`

# `receive_object`

Create an object without an activity

# `restore_placeholder`

Makes the placeholder `id` a placeholder again after the creation of its object failed: soft-deleted (which only hard-deletes a row of its `APActivity` type, of which it has none), and standing where it can in its thread without knowing it (as its own opener). Its object fills it when it next arrives. Doesn't check that `id` is a placeholder: on an object's pointer it hides the object.

# `save_edge_canonical_uri`

Keeps the AP id of an incoming Like, Announce or Follow as the `Peered` canonical URI of the edge it made, so a later `Undo` that names it by its id alone (`undo_edge_by_ap_id/2`) can find the edge once the activity's AP row is pruned.

Limitations: costs one `Peered` insert (plus a Peer get-or-create) per incoming Like, Announce or Follow; does nothing for other activity types, for a local activity, or when `edge` is not the Like/Boost/Follow it made (eg. a follow request); edges made before this was kept have no URI.

# `undo_edge_by_ap_id`

Takes back the Like, Announce or Follow that an incoming `Undo` names by its AP id alone, found by the `Peered` URI saved for its edge (`save_edge_canonical_uri/2`). Done only when the edge was made by the Undo's actor.

A Follow of a group we host that made a membership is found through that membership, and undone as an embedded `Undo` of it is: the membership goes with the follow and the group tells its other members.

Limitations: finds nothing (`{:error, :not_found}`, and the caller carries on as before) for an edge made before its URI was kept, and for a Follow of a group we host that made no membership (the person already followed, or joined first), as the URI is linked to one record only.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
