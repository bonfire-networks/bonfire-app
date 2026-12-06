# `ActivityPub.Federator.WebFinger`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/webfinger.ex#L3)

Serves and fetches data (mainly actor URI) necessary for federation when only the username and host is known.

Lookups go through `ActivityPub.Safety.ORF`, which checks each host on its own. So in allowlist-only mode, a handle whose domain differs from the instance's (e.g. `@alice@example.com` served by `social.example.com`) only resolves and federates if both domains are allowlisted.

# `finger`

Fetches webfinger data for an account given in "@username@domain.tld" format.

Pass `opts` to scope the instance-restriction check. The caller owns directionality and context:
`direction: :out` for an outgoing interaction the local user initiates, plus `by_actor:` (an AP
`Actor`) or `current_user:` (a local user) so per-user blocks apply. With no `direction`, the
check falls back to blocking on *any* block type (a safe default for neutral/inbound lookups).

# `finger_host`

FEP-d556: Discover the server actor for a host via WebFinger.
Queries `resource=https://host/` and extracts the `self` link.

# `local_hostname`

# `output`

Serves a webfinger response for the requested username.

# `represent_user`

Formats gathered data into a JRD format.

# `webfinger_from_json`

Processes an incoming webfinger JSON document into a map of useful data.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
