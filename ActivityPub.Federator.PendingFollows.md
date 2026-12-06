# `ActivityPub.Federator.PendingFollows`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/pending_follows.ex#L1)

Sends one of our Follows once more when it is still pending a few minutes after its delivery.

Lemmy 0.19 never sends the Accept of the first Follow it gets from an instance it hadn't seen yet: it starts sending to that instance at its next check of its instance list, and skips what was queued before. It answers every Follow with an Accept, so one more Follow gets the Accept. That Follow has a new id, as Lemmy drops an activity id it has already received, and it is stored, as an incoming Accept must find the Follow it embeds.

Each delivered Follow gets one check, scheduled `:resend_pending_follow_after` (a duration in milliseconds, or `false` for no checks) after the delivery got a 2xx. The re-sent Follow gets no check of its own, so a Follow is re-sent once at most.

# `check`

Runs the check of a delivered Follow, from its job. If the Follow is still pending and still the newest Follow from that actor to that actor, sends a new one. An Accept or a Reject (of this Follow or a newer one) and an unfollow (`ActivityPub.unfollow/2` marks the Follow `"undo"`) each set its state, so the check then cancels.

# `maybe_queue_check`

After a delivery got a 2xx, queues the check if what it delivered is a Follow.

# `op`

# `resend_after`

How long after the delivery of a Follow to check it, in milliseconds, or `false`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
