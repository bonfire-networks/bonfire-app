# `ActivityPub.Safety.IntegrityProofs.Resolver`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/integrity_proofs/resolver.ex#L2)

Turns a proof's `verificationMethod` into a public key and the actor who controls it.

The key is read from the actor document, in `assertionMethod` (FEP-521a) for a proof, or in `authentication` too for an HTTP signature (see `methods/2`), as a Multikey (https://www.w3.org/TR/cid/#Multikey). That is what makes it a *reciprocal claim* in FEP-fe34's terms: the proof names the key, and the actor's own server says the key is theirs. A key that only the proof vouches for proves nothing.

  * an `https:` method such as `https://server.example/users/alice#ed25519-key` is looked up in the actor at the address before the `#`
  * a `did:key:` method carries its key in the DID itself, so nothing is fetched for the key, but it is only accepted when the owner's actor lists that same key. Without that, anyone could mint a key and sign as anybody.

What this does not check: that the controller is the owner of the signed document, and that the key's origin is the document's. Those belong to `ActivityPub.Safety.IntegrityProofs.verify/1`, which knows the document.

# `resolved`

```elixir
@type resolved() :: %{
  controller: String.t(),
  key: {ActivityPub.Safety.Multibase.key_type(), binary()}
}
```

# `methods`

The verification methods an actor document lists for a purpose (CID 1.0), as maps:

  * `:assertion` (default): those in `assertionMethod`, which may sign proofs
  * `:authentication`: those in `authentication`, which may sign HTTP requests, and those in `assertionMethod` too, as Pixelfed signs HTTP requests with them

A relationship holds each method embedded (a map) or by reference (its `id`, a string). A reference is to a map with that `id` anywhere in the document: in `verificationMethod`, `assertionMethod` or `authentication` (CID 1.0 §2.2.4). A map in `verificationMethod` that no relationship names is listed for no purpose.

# `named_by`

The verification methods one relationship of an actor document (eg. `"authentication"`) names, embedded or by reference, as maps (see `methods/2`).

# `resolve`

```elixir
@spec resolve(term(), keyword()) :: {:ok, resolved()} | {:error, atom()}
```

Resolves a verification method.

Options:

  * `:purpose`: what the key is to verify, `:assertion` (a proof, the default) or `:authentication` (an HTTP signature); see `methods/2`. A `did:key:` method is for proofs only.
  * `:fresh`: fetch the actor from its server, skipping what we hold. For a key that has been rotated, which a failed signature is the only sign of.
  * `:owner`: the actor id the signed document belongs to. Needed for a `did:key:` method, which says nothing about who it belongs to.

A method missing from an actor we already hold is looked for once more on the server before it counts as missing.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
