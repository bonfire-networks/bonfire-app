# `ActivityPub.Safety.Multibase`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/multibase.ex#L4)

The multibase and multicodec encodings that FEP-8b32 and W3C Data Integrity use for keys and signatures.

Two multibase headers are read, since the two cryptosuites disagree about the alphabet:

  * `z`, base58btc: Ed25519 keys (`z6Mk…`) and the `proofValue` of `eddsa-jcs-2022`
  * `u`, base64url without padding: ML-DSA-44 keys and the `proofValue` of `mldsa44-jcs-2024`

A value is read by its header, not by what the caller expects, so a document is read with whatever its signer used. Every other multibase header is refused by name rather than guessed at.

A Multikey (`publicKeyMultibase`) is the multibase text of a multicodec varint followed by the raw public key. `decode_multikey/1` reads the key types we verify with: Ed25519 and ML-DSA-44, 65 and 87.

# `encoding`

```elixir
@type encoding() :: :base58btc | :base64url
```

# `key_type`

```elixir
@type key_type() :: :ed25519 | :mldsa44 | :mldsa65 | :mldsa87
```

# `decode`

```elixir
@spec decode(term()) ::
  {:ok, binary()}
  | {:error, :unsupported_multibase | :invalid_base58 | :invalid_base64url}
```

Decodes a multibase string into bytes, by its header.

    iex> ActivityPub.Safety.Multibase.decode("z7paNL19xttacUY")
    {:ok, "yes mani !"}

    iex> ActivityPub.Safety.Multibase.decode("uAQ")
    {:ok, <<1>>}

    iex> ActivityPub.Safety.Multibase.decode("f6869")
    {:error, :unsupported_multibase}

# `decode_multikey`

```elixir
@spec decode_multikey(term()) :: {:ok, {key_type(), binary()}} | {:error, atom()}
```

Reads a Multikey `publicKeyMultibase` value into its key type and raw public key.

Fails with `:unsupported_multibase` (a header other than `z` or `u`), `:unsupported_key_type` (a multicodec we do not verify with), `:bad_key_length` (the size is wrong for that type), or `:invalid_varint`.

# `decode_varint`

```elixir
@spec decode_varint(binary()) ::
  {:ok, non_neg_integer(), binary()} | {:error, :invalid_varint}
```

Reads a varint from the front of some bytes, returning the code and the rest. Strict: a varint of more than nine bytes, or one padded with a trailing zero byte (a second way of writing the same number), is refused.

# `encode`

```elixir
@spec encode(binary(), encoding()) :: String.t()
```

Encodes bytes as a multibase string, with the `z` header for `:base58btc` or the `u` header (no padding) for `:base64url`.

    iex> ActivityPub.Safety.Multibase.encode("yes mani !", :base58btc)
    "z7paNL19xttacUY"

    iex> ActivityPub.Safety.Multibase.encode(<<1>>, :base64url)
    "uAQ"

# `encode_varint`

```elixir
@spec encode_varint(non_neg_integer()) :: binary()
```

The multicodec varint (unsigned LEB128) of a code.

    iex> ActivityPub.Safety.Multibase.encode_varint(0xED)
    <<0xED, 0x01>>

    iex> ActivityPub.Safety.Multibase.encode_varint(0x1210)
    <<0x90, 0x24>>

---

*Consult [api-reference.md](api-reference.md) for complete listing*
