# `ActivityPub.Safety.LinkedDataSignatures`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/linked_data_signatures/linked_data_signatures.ex#L1)

Verify incoming Linked Data Signatures (RsaSignature2017) on ActivityPub activities.

LD signatures attach a cryptographic signature to the JSON-LD activity body itself, unlike HTTP signatures which sign the HTTP request. This allows verification of activities forwarded via relays or from servers that have shut down.

This module implements verify-only — we verify incoming LD signatures but do not sign outgoing activities with them (HTTP signatures cover that).

The verification algorithm matches Mastodon's implementation:
1. Extract the `signature` field and validate it's RsaSignature2017
2. Build an options hash from the signature metadata + identity context
3. Build a document hash from the activity without the signature
4. Concatenate both SHA-256 hex digests
5. RSA-verify against the signer's public key

# `enabled?`

Whether LD signatures are checked at all: `config :activity_pub, :incoming_signatures, ld_signatures: :verify`. With `:ignore` (the default) a document is handled as if it carried none.

# `has_verifiable_signature?`

```elixir
@spec has_verifiable_signature?(map()) :: boolean()
```

Check whether an activity JSON contains an LD signature that we can verify.

# `verify`

```elixir
@spec verify(map()) :: {:ok, String.t()} | {:error, term()}
```

Verify a Linked Data Signature on an activity.

Returns `{:ok, creator_ap_id}` if the signature is valid and over all of `json`. Returns `{:error, :partially_unsigned}` if it is valid but `json` has keys no term definition covers, which the signature isn't over (`verify_document/1` gives the part it is over), and `{:error, reason}` if verification fails.

With `config :activity_pub, :incoming_signatures, ld_signatures: :ignore` (the default) an LD signature is handled as absent: `{:error, :no_signature}`.

# `verify_document`

```elixir
@spec verify_document(map()) :: {:ok, String.t(), map()} | {:error, term()}
```

Verify a Linked Data Signature on an activity, as `verify/1` does, and return what it is over: `{:ok, creator_ap_id, signed}`, where `signed` is `json` without the keys no term definition covers (the signature isn't over them). Act on `signed`, not on `json`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
