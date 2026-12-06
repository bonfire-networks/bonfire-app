# `ActivityPub.Safety.IntegrityProofs`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/integrity_proofs/integrity_proofs.ex#L2)

Verifies FEP-8b32 object integrity proofs: a signature that travels inside an activity or object, so it can be checked without asking the sender, and still holds when someone else passes the document on.

`verify/2` returns `{:ok, controller}`, the actor whose key signed it, or an error naming why not. Any error means "this proof does not authenticate the document", and the receiver goes on to the other ways of authenticating it (the HTTP signature, a legacy LD signature, fetching it from its origin). A proof is never a reason to refuse a delivery that could be authenticated otherwise.

What is checked, in order:

  1. the proof's own fields: `type`, `cryptosuite`, `proofPurpose`, `verificationMethod`, `proofValue`, that it is not a link in a chain, `created`, `expires`, `domain`
  2. who the document belongs to (`actor`, else `attributedTo`), which must be one actor
  3. that the key lives on the same origin as the document (FEP-fe34)
  4. the key, from the actor's `assertionMethod` (`ActivityPub.Safety.IntegrityProofs.Resolver`), and that its controller is the owner
  5. the signature, over the hashes `ActivityPub.Safety.IntegrityProofs.Proof` builds

Cheap checks come first and nothing is fetched until the proof is worth it. A signature that fails against the key we hold is checked once more against a freshly fetched actor, in case the key was rotated, and then it is final.

A proof does not make a document acceptable by itself. It says who wrote it; whether that actor may do what the document does, and whether the document may sit on its host, is `ActivityPub.Safety.Containment` and the rest of the receiving path.

# `check`

```elixir
@spec check(term(), keyword()) ::
  {:valid, String.t()}
  | {:invalid, atom()}
  | {:unverifiable, atom()}
  | {:none, atom()}
```

What a receiver wants to know about a document's proof: whether it can be relied on, is evidence against the document, or tells nothing.

  * `{:valid, controller}`: it verifies, and `controller` made the document
  * `{:invalid, reason}`: it does not, and the reason is evidence against the document, as a broken LD signature is. A relayed copy carrying one is not to be trusted
  * `{:unverifiable, reason}`: it cannot be checked here; carry on as if it were not there
  * `{:none, reason}`: there is no proof that stands for it, `:no_proof` when there is none at all

A `Create` or `Update` with no proof of its own is judged by its object's proof, when the object belongs to the activity's actor. When the object's proof does not stand for the activity, the reason says why: `:object_by_someone_else`, `:envelope_adds_to_object` (other addressing, or an id off its owner's origin), or the owner the activity or object lacks (`owner/1`).

Takes the options of `verify/2`.

# `created_now`

The time a proof is made at (its `created`): ISO 8601 UTC to the second, the usual form, which strict parsers expect. A publish takes it once, so all its documents get the same.

# `domain_check_mode`

```elixir
@spec domain_check_mode() :: :strict | :relay | :off
```

How a proof's `domain` is checked, from the `object_integrity_domain_check` setting (`:relay` when unset):

  * `:strict`: the proof must name our own origin
  * `:relay`: or, for an activity a group relayed to us, the group's
  * `:off`: `domain` is not looked at

A proof with no `domain` passes in all three.

# `has_proof?`

```elixir
@spec has_proof?(term()) :: boolean()
```

Whether a document carries a proof (or several) to look at.

# `owner`

Who a document belongs to, so whose signature can vouch for it (FEP-fe34): an actor document's own `id`, an activity's `actor`, anything else's `attributedTo`. `{:ok, owner}`, or `{:error, :multiple_owners}` for several (not covered by FEP-fe34, and taking the first would let a second one ride on someone else's key) or `{:error, :no_owner}`. The rule for an LD signature too (`ActivityPub.Safety.author_signature/2`).

# `sign`

```elixir
@spec sign(map(), map(), keyword()) :: {:ok, map()} | {:error, atom()}
```

Puts a proof on a document that `actor`, one of ours, authored, signed with the actor's derived Ed25519 key (`ActivityPub.Safety.Keys.ed25519_keypair/1`), the same construction `verify/2` checks.

Options: `:cryptosuite` (default the `object_integrity_cryptosuite` setting, `eddsa-jcs-2022`), and `:created`, an ISO 8601 UTC time (default now, to the second).

Errors: `{:error, :already_signed}` (a document carries at most one proof), `{:error, :unsupported_cryptosuite}`, `{:error, :not_the_owner}` (the document is somebody else's: a copy of it that we relay is not ours to sign), and whatever `Keys.ed25519_keypair/1` says for an actor that is not ours.

# `verify`

```elixir
@spec verify(term(), keyword()) :: {:ok, String.t()} | {:error, atom()}
```

Verifies the proof (or proofs) on a document.

Options:

  * `:relayed_by`: the actor id of the group that passed this on, for the `:relay` domain check
  * `:domain_check`: replaces the setting, see `domain_check_mode/0`
  * `:origin`: our own origin, for the `domain` check (default: this instance's)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
