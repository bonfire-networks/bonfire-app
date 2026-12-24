# `ActivityPub.Federator.Forwarder`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/forwarder.ex#L2)

Inbox forwarding (ActivityPub 7.1.2): a reply that reaches us in one of our users' threads is passed on to their followers on other servers, who would otherwise see the post but not the conversation under it. So are an `Update` and a `Delete` of such a reply, and the `Delete` of a quote authorization that one of our users' posts was given (FEP-044f), so that those who got the post learn that its quote is no longer approved.

Only what its author signed (an FEP-8b32 proof, or an LD signature) and that holds, since it is passed on exactly as it reached us and a receiver has to be able to trust it came from its author and not from us. Only public or unlisted, and never our own (that is published, not forwarded).

It goes to the remote followers of every local author up the reply chain, and of the actors the adapter names (`ActivityPub.Federator.Adapter.forward_to_followers_of_actors/2`), each inbox once, leaving out the sender's and every inbox the author addressed, which have it already. Signed as one of those local actors: any will do, since a receiver trusts the author's own signature on it.

# `maybe_forward`

Queues `received`, exactly as it reached us, for each inbox of the `recipients/2` asked before handling it, signed as their signer: only when the handling accepted it (`result` is `{:ok, _}`), and its author's own proof or LD signature holds (`ActivityPub.Safety.vouched_by_signature/2`, which marks the stored activity when it does).

Each decision is told as a telemetry event, `[:activity_pub, :forwarder, :decided]`, with the number of inboxes (`%{inboxes: n}`) and, as metadata, the activity's `activity_id` and `activity_type` and the `decision`: `{:ok, %{inboxes: inboxes}}`, or `{:skip, reason}` (`:not_handled` when the handling refused it, `{:unsigned, why}`, `{:signature_does_not_hold, why}`), so what was forwarded, and why not, can be seen.

# `recipients`

Whom a received activity is forwarded to, and as whom: `{:ok, %{inboxes: inboxes, signer: actor}}`, or `{:skip, reason}`.

Asked before the activity is handled, since a `Delete` takes away the reply it is found through. Whether its author signed it is asked after, in `maybe_forward/3`, of the activity as stored, so what the check finds is kept with it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
