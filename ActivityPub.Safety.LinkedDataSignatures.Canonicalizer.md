# `ActivityPub.Safety.LinkedDataSignatures.Canonicalizer`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/linked_data_signatures/canonicalizer.ex#L1)

JSON-LD canonicalization (URDNA2015/RDFC-1.0) for Linked Data Signature verification.

Expands a JSON-LD map, converts to RDF, canonicalizes the dataset, serializes to N-Quads, and returns a SHA-256 hex digest. This matches Mastodon's approach for RsaSignature2017.

# `canonicalize`

```elixir
@spec canonicalize(map()) :: {:ok, String.t()} | {:error, term()}
```

Canonicalize a JSON-LD map to an N-Quads string using RDFC-1.0 (URDNA2015).

# `document`

```elixir
@spec document(map()) :: {:ok, map()} | {:error, term()}
```

What a signature over `json_map` is checked against: the SHA-256 hex `hash` of its canonical N-Quads, its RDF `dataset`, the `root`, the id its top-level node expands to (`nil` for a blank node), and `unsigned`, the paths (keys and list indexes) to the keys of `json_map` that have no term definition, so aren't in the RDF and aren't covered by a signature.

# `hash`

```elixir
@spec hash(map()) :: {:ok, String.t()} | {:error, term()}
```

Canonicalize a JSON-LD map and return its SHA-256 hex digest.

Returns `{:ok, hex_string}` where `hex_string` is a 64-char lowercase hex
SHA-256 digest of the URDNA2015-canonicalized N-Quads representation.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
