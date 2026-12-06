# `ActivityPub.Safety.IntegrityProofs.Cryptosuites`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/integrity_proofs/cryptosuites.ex#L2)

The signature half of the JCS Data Integrity cryptosuites: given the 64 bytes `ActivityPub.Safety.IntegrityProofs.Proof.hash_data/2` produced, check a signature with a public key.

  * `eddsa-jcs-2022`: Ed25519, 64-byte signature, 32-byte key (https://www.w3.org/TR/vc-di-eddsa/)
  * `mldsa44-jcs-2024`: ML-DSA-44, 2420-byte signature, 1312-byte key (https://www.w3.org/TR/vc-di-quantum-resistant/)

Both are JCS with SHA-256, so they differ only here. The RDF-canonicalisation suites (`eddsa-rdfc-2022` and the like) need a JSON-LD processor, which is the attack surface this work avoids, and ECDSA is not what the fediverse uses, so those are `:unsupported_cryptosuite`.

ML-DSA exists only when the OpenSSL that OTP was built against has it, so `supported/0` is decided at run time. Where it is missing, an ML-DSA proof is treated as one we cannot check, like an unknown suite, and the delivery goes on to other authentication.

This module knows nothing about ActivityPub, so it can move into a package of its own.

# `key`

```elixir
@type key() :: {:ed25519 | :mldsa44, binary()}
```

# `supported`

```elixir
@spec supported() :: [String.t()]
```

The cryptosuites that can be checked on this machine.

# `verify`

```elixir
@spec verify(term(), binary(), binary(), key(), keyword()) :: :ok | {:error, atom()}
```

Checks `signature` over `hash_data` with the public key, for the proof's `cryptosuite`.

The key is what `ActivityPub.Safety.Multibase.decode_multikey/1` returns. Returns `:ok`, or an error:

  * `:unsupported_cryptosuite`: not one of `supported/0` (the `supported:` option replaces that list, for tests)
  * `:key_type_mismatch`: an Ed25519 key named by an ML-DSA proof, or the other way round
  * `:bad_key`, `:bad_key_length`, `:bad_hash`, `:bad_signature_size`: wrong shape, refused before any cryptography runs
  * `:bad_signature`: the shapes are right and the signature does not verify

---

*Consult [api-reference.md](api-reference.md) for complete listing*
