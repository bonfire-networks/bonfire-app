# `Bonfire.Federate.ActivityPub.ActorDelegation`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/adapter/actor_delegation.ex#L1)

Which remote signers may publish *as* a local actor through that actor's C2S outbox.

A remote system (e.g. event software on another host) can POST to `/pub/actors/<username>/outbox` authenticated by HTTP signature rather than OAuth, and have the activity created as the local actor. That is impersonation, so it is off unless the instance explicitly allowlists the signer for that actor.

Configured by the `AP_DELEGATED_ACTORS` env var. Entries are separated by `;`, the local actor's username from its signers by the FIRST `:` (signer URIs contain `:` themselves), and signers from each other by `,`:

    AP_DELEGATED_ACTORS="events:lauti.org;alice:https://social.org/actors/alice,https://alice.org"

A signer entry is either a bare instance hostname which admits any actor on that instance, or a full actor URI which admits only that actor. A URI like `https://alice.org` is the second kind: it is an instance actor's own id, not a wildcard for its host. Trailing slashes are ignored on both sides, so `lauti.org/`, `https://alice.org/` and a signer id that ends in `/` mean what they would without it.

The lib asks for this via the optional `maybe_delegated_user/2` adapter callback, so nothing in `activity_pub` knows how the decision is made, a future version could express it as a per-user circle/boundary instead, with no change on the lib side.

# `allowed_signers`

The configured signer entries for a local actor's username (empty when none).

# `config`

The parsed `AP_DELEGATED_ACTORS` var as `%{username => [signer_entry]}`.

# `delegated?`

Whether `signer` (a remote actor, or its AP ID) may post as the local actor named `username`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
