# `ActivityPub.Safety.Keys`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/keys.ex#L1)

Handles RSA keys for Actors & helpers for HTTP signatures

# `add_public_key`

# `cast_uri`

# `ed25519_keypair`

The Ed25519 key of a local actor, for FEP-8b32 integrity proofs, as `{:ok, {public, private}}` (32 bytes each).

It is derived, not stored: HKDF-SHA256 over the DER of the actor's RSA private key (the DER, not the PEM text, so line wrapping cannot change it), with no salt and a label, gives the seed. So it is the same every time, needs no migration, and changes if the RSA key does. The actor's id is not an input, so a move to another domain keeps the key. A local actor with no RSA key yet gets one first.

`{:error, _}` for an actor that is not ours, or has no key.

# `ensure_keys_present`

Checks if an actor struct has a non-nil keys field and generates a PEM if it doesn't.

# `fetch_public_key_for_ap_id`

Fetches the remote public key for given actor AP ID.

# `generate_rsa_pem`

# `get_public_key_for_ap_id`

Get the public key for given actor AP ID.

# `http_host`

# `key_id_to_actor_id`

# `keypair_from_pem`

# `maybe_add_fetch_signature_headers`

# `mldsa_keypair`

The ML-DSA key of a local actor at a level (default: `mldsa_level/0`), as `{:ok, %{level: "ml-dsa-44", private: private, public: public}}` with the `:public_key` records, for RFC 9421 HTTP signatures.

It can't be derived from the RSA key, as the Ed25519 key is: OTP can't compute an ML-DSA public key from a seed. So it is made the first time it is asked for, and stored as two more PEM blocks (PKCS#8 private, SubjectPublicKeyInfo public) after the RSA key, in the same text. A key at another level is kept, so a level change doesn't make signatures already sent unverifiable.

`{:error, _}` for an actor that is not ours, a level other than the three, or an OTP without ML-DSA or that can't store its keys (29.1.2).

# `mldsa_keys_from_pem`

The ML-DSA keys stored in a key text, by level: `%{"ml-dsa-44" => %{level:, private:, public:}}`. A level's private key is paired with the public key of the same level; the first of each is taken.

# `mldsa_level`

The ML-DSA level this instance makes keys at, as the RFC 9421 `alg` name (`"ml-dsa-44"` unless configured).

# `public_key_decode`

# `public_key_from_data`

# `sign`

Signs a request as the actor: with its RSA key (`#main-key`), or, given `alg: "ed25519"` or an ML-DSA level (`"ml-dsa-44"` …) and `format: :rfc9421`, with that key (`#ed25519-key`, `#ml-dsa-44-key` …, made first if it's an ML-DSA level the actor has no key for). If that key can't be had (eg. an OTP without ML-DSA), it signs with RSA instead.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
