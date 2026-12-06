# `ActivityPub.Test.IntegrityProofHelpers`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/testing/integrity_proof_helpers.ex#L1)

Builds signed documents for tests, with throwaway keys, using the same hashing as verification (`ActivityPub.Safety.IntegrityProofs.Proof`).

Not the signer, `ActivityPub.Safety.IntegrityProofs.sign/3`, which signs as one of our own actors: this signs as anyone, with a key the test holds, so that a test can play a remote author, or change one thing about a document (its owner, the proof's `domain`, its expiry) and sign it again. The spec vectors and the captures from Mitra are what show the construction itself is right.

In `lib/testing` rather than `test/support` so the tests of an application using this library can use it too.

# `create_note`

A public `Create` of a `Note`, by `actor_id`, with ids on the actor's own origin.

# `multikey`

The Multikey entry an actor lists under `assertionMethod` for a key.

# `new_key`

A throwaway key: `%{type:, public:, private:, multibase:}`, the multibase being what an actor lists as `publicKeyMultibase`.

# `sign`

Adds a proof to a document.

Options: `:verification_method` (default: the actor's `#ed25519-key`, the actor being the document's `actor` or `attributedTo`), `:created`, and `:proof`, a map merged over the proof before it is signed (to add `expires`, `domain`, `previousProof`, a different `proofPurpose`, and so on).

`:context_style` is how the proof's `@context` is handled, the three ways in use (see `ActivityPub.Safety.IntegrityProofs.Proof`): `:spec` (default) puts the document's `@context` in the proof, `:mitra` leaves it out and hashes without it, `:draft` leaves it out but hashes as if it were there.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
