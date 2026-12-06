# `ActivityPub.Safety.IntegrityProofs.Outgoing`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/integrity_proofs/outgoing.ex#L2)

Signs what we send (FEP-8b32), as the publisher hands it over, once each inbox's document is final: nothing may touch the body after this.

  * a `Create` or `Update`: the object first, then the activity around it. The object's proof is the durable one (it is fetched by id, embedded in boosts and relays); the activity's is the one Mastodon reads, on a top-level activity from someone other than the HTTP signer
  * any other activity: the activity

A document we did not author is returned exactly as it came: a remote author's `Create` that our group relays carries its author's proof, if any, and is not ours to sign (`IntegrityProofs.sign/3` says `:not_the_owner`). A signing that fails sends the document unsigned, with a warning: a federation that works without proofs is better than one that stops.

Documents that come out the same for several inboxes are signed once: the publisher passes `cache` from one inbox to the next, and one publish has one `created`.

# `enabled?`

Whether we sign what we send: the `sign_object_integrity_proofs` setting, on by default.

# `sign`

```elixir
@spec sign(map(), map(), String.t(), map()) :: {map(), map()}
```

Signs `document` for `actor`, returning it with the `cache` to pass to the next call.

`created` is the time of the proofs, the same for all the documents of one publish.

# `sign_stored`

The signed public form of a local object, to be kept with it (`data_received`) when it is stored: the document as `ActivityPub.Web.ObjectView` serves it (`Transformer.prepare_outgoing/2`, then without `bto` and `bcc`), signed by its owner. `{:ok, signed}`, or `:error` when signing is off, the owner is not a local actor, or it has no key yet.

Signed once here, and not on each fetch, so what is served is the one document that verifies. Never makes the actor's keys: that saves the actor (and generates an RSA key), which is not for storing an object to do, and which published an `Update` of the actor into its outbox. An actor with no key yet has its objects signed when they are delivered, as before.

# `signer`

The actor to sign a publish as, with its RSA key in place (made first when it has none yet), or `nil` when that cannot be had.

The Ed25519 key is derived from the RSA key, so the keys are made (or read, `Keys.ensure_keys_present/1` takes what is stored if there is a key already) once per publish, and everything of that publish is signed with the actor this returns, rather than looking them up again for each document.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
