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

# `no_federation_module_match`

# `receive_activity`

# `receive_activity`

# `receive_object`

Create an object without an activity

---

*Consult [api-reference.md](api-reference.md) for complete listing*
