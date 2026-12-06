# `ActivityPub.C2S`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/c2s.ex#L1)

Handles ActivityPub Client-to-Server (C2S) protocol.

Processes incoming C2S activities by validating the authenticated actor,
preparing the activity data, and routing through the standard ActivityPub
processing pipeline via `Transformer.handle_incoming`.

# `authorize_outbox`

Who may publish through an actor's outbox, given the outbox route's params.

The outbox belongs to the actor named in the path, so only they may write to it. Because the outbox POST routes share the inbox's HTTP signature pipeline, the authenticated actor can be a REMOTE peer which is not a C2S client, and is refused unless the host app delegates that signer to publish as this actor (the optional `maybe_delegated_user/2` adapter callback, which returns the local identity to act as).

Pass `valid_signature: true` when the request carried a verified HTTP signature.

Returns `{:ok, actor_to_publish_as, delegation}`, where `delegation` is nil for an actor posting to their own outbox, or `%{user: local_user, delegated_from: signer_ap_id}` for a delegated signer.

# `handle_c2s_activity`

Handles a C2S activity posted to an actor's outbox.

The identity is the AUTHENTICATED `current_actor` (established by `authorize_outbox/3`), the `activity` is the raw posted document (from `conn.body_params`, so router path params like the actor's id/username are never injected into it). Rejects a document that tries to attribute itself to a DIFFERENT actor; otherwise stamps `current_actor` as the actor and routes through
`Transformer.handle_incoming` with `local: true`.

Pass `delegated_from: <signer ap id>` when the poster is a delegated remote signer rather than the actor's own client, so the document's source URL survives id rewriting.

# `handle_outbox_post`

Authorize and process a POST to an actor's outbox.

`params` are the outbox route's params (which name the outbox), `document` is the posted activity
(read from the request body, never the merged params — see `handle_c2s_activity/3`). Pass the
authenticated `current_actor:` and whether the request carried a verified `valid_signature:`.

# `maybe_wrap_object_in_create`

Wraps a bare object (like a Note) in a Create activity if needed.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
