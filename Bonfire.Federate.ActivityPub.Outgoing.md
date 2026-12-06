# `Bonfire.Federate.ActivityPub.Outgoing`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/adapter/outgoing.ex#L2)

# `ap_activity!`

# `federate_outgoing?`

# `maybe_federate`

# `preparation_error`

# `preparation_error`

# `push_actor_update`

# `push_now!`

# `push_undelete`

Tells other instances that a deleted local actor is back (eg. an unarchived group): turns its tombstone back into the actor, sends an `Undo` of its `Delete` from `subject` (whoever restored it, as Lemmy expects a moderator to), then an actor `Update`, for software that doesn't read an `Undo` of a deletion.

# `send_accept`

Accepts an incoming activity on behalf of `accepter`, addressed back to whoever sent it.

Answers in the verb we were sent, by handing the received activity straight to `ActivityPub.accept/1`: a `Join` is answered with `Accept{Join}` and a `Follow` with `Accept{Follow}`, so a peer hears back in the vocabulary it used rather than ours.

Non-fatal, which every caller relies on: whatever the activity asked for is already recorded by the time this runs, and in allowlist-only or archipelago mode delivering the reply to a non-allowlisted remote is legitimately filtered out. A failure is warned and returned, never raised.

# `send_reject`

A group we host refusing a moderation activity (a `Lock`, a ban's `Block`, a removal's `Delete`) from someone elsewhere tells them, with a `Reject` of it from the group, so their instance takes back what it applied on their side (`Bonfire.Social.Moderations.refuse_applied/3` there). Nothing for a group we only mirror, whose origin answers, nor for an activity of our own.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
