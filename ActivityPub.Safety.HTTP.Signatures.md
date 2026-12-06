# `ActivityPub.Safety.HTTP.Signatures`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/http_signatures_adapter.ex#L1)

Implementation for behaviour from `HTTPSignatures` library.

Also provides signature format discovery helpers for adaptive signing
(RFC 9421 vs draft-cavage), using the per-host cache (`ActivityPub.Instances.get_host_cache/2`) for the format
and FEP-844e for capability detection.

# `accepted_key?`

Whether a signature by this kind of key may be accepted: not when its algorithm is disabled in `http_signature_algs`.

# `choose_signature_alg`

The algorithm to sign an RFC 9421 request to a host with, or nil for RSA: the first of `signature_algs/0` the host is known to verify (see `get_signature_algs/1`). RSA, which every host verifies, ends the search, and is the last resort even when disabled, as some hosts verify nothing else.

# `determine_signature_format`

Determines the signature format to use for a given host.

Checks (in order):
1. Cachex cache
2. FEP-844e on recipient actor data (if provided)
3. Stored service actor in DB
4. Default to `:cavage`

# `fetch_fresh_public_key`

Fetch public key from remote actor

# `fetch_public_key`

Get or fetch public key from local cache/DB

# `get_public_key`

Get public key from local cache/DB

# `get_signature_algs`

The algorithms other than RSA (`"ed25519"`, `"ml-dsa-44"`, `"ml-dsa-65"`, `"ml-dsa-87"`) a host is known to verify RFC 9421 signatures with: learned from the `alg`s of its `Accept-Signature` responses, from the `alg` of requests it signs to us, and (ML-DSA only) from the Multikeys its actors publish (see `maybe_note_multikey_algs/1`). `[]` when none is known, and then it gets RSA.

# `get_signature_format`

Gets the cached signature format for a host.

Returns `:rfc9421`, `:cavage`, or `nil` if unknown.

# `maybe_cache_accept_signature`

Checks response headers for `Accept-Signature` (RFC 9421 §5.1) and caches the format if present. Works with both GET and POST responses.

Accepts either a `%{headers: list}` response struct or a plain headers list, plus a host string or URI/URL to extract the host from.

# `maybe_extract_generator_info`

Extracts service_actor_uri and RFC 9421 support from actor data.

Handles two cases:
- User actors with a `generator` field (FEP-844e) pointing to the Application
- Application/service actors with `implements` directly on themselves

# `maybe_note_multikey_algs`

Notes the algorithms of an actor's published Multikeys as ones its host verifies. Only keys the actor itself controls count.

- In `authentication` (CID 1.0), the keys the actor signs HTTP requests with: Ed25519 and ML-DSA.
- In `assertionMethod` (FEP-521a): ML-DSA only. Servers publish an Ed25519 key there for object integrity proofs (FEP-8b32) without verifying Ed25519 HTTP signatures, so a request signed with it gets a 401. Such a host gets Ed25519 once it signs a request to us with it, names it in `Accept-Signature`, or lists it in `authentication`.

# `maybe_put_signature_algs`

Adds to the algorithms a host is known to verify (see `get_signature_algs/1`); any but those we sign with is left out.

# `maybe_put_signature_format`

Caches the signature format for a host.

# `prefer_for`

The shortest `prefer` for `http_signature_algs` that gives `order` back from `signature_algs/1`, up to RSA (nothing after it is signed with), ignoring algorithms that aren't in `order` (eg. disabled ones). An order that keeps the built-in one gives `[]`, so what a later release adds to the built-in order still takes its place.

    iex> prefer_for(["ed25519", "ml-dsa-44", "ml-dsa-65", "ml-dsa-87", "rsa-v1_5-sha256"])
    ["ed25519"]

# `signature_algs`

The HTTP signature algorithms, most preferred to sign with first, from the built-in order (ML-DSA-44, ML-DSA-65, ML-DSA-87, RSA, Ed25519) and the changes configured in `http_signature_algs`: those in `prefer` first, in that order (a set `pq_signature_level` after them), and none of those in `disabled`. Holding only changes, the config leaves room for what a later release adds to the built-in order.

    config :activity_pub, http_signature_algs: [prefer: ["ed25519"], disabled: ["ml-dsa-87"]]

# `supported_signature_algs`

The built-in algorithms this node can sign with, in the built-in order: the ML-DSA levels only when OTP has them (built against OpenSSL 3.5 or later).

# `supports_rfc9421?`

Checks if actor data advertises RFC 9421 support via FEP-844e.

Looks for an entry whose URI contains `rfc9421` in `actor.generator.implements` (user actors),
or directly in `actor.implements` (Application/service actors which are
themselves the generator).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
