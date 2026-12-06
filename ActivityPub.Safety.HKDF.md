# `ActivityPub.Safety.HKDF`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/hkdf.ex#L29)

Provides a simple Hashed Message Authentication Code (HMAC)-based
key derivation function (HKDF).

## Process

Keys are derived in two steps:

  1. Extract - a pseudorandom key is extracted from an input key material and optional salt.
  2. Expand - an output key material of a specific length is expanded from hashes of the pseudorandom key and an optional info message.

## Source

Defined in [RFC 5869](https://tools.ietf.org/html/rfc5869). OTP's `:crypto` has no HKDF. Tested against the RFC's own test vectors.

# `compatibility_only_hash`

```elixir
@type compatibility_only_hash() :: :md5
```

The `compatibility_only_hash/0` algorithms are recommended only for compatibility with existing applications.

# `hash_fun`

```elixir
@type hash_fun() :: sha1() | sha2() | sha3() | compatibility_only_hash()
```

# `info`

```elixir
@type info() :: binary()
```

# `input_key_material`

```elixir
@type input_key_material() :: binary()
```

# `length`

```elixir
@type length() :: non_neg_integer()
```

# `output_key_material`

```elixir
@type output_key_material() :: binary()
```

# `pseudorandom_key`

```elixir
@type pseudorandom_key() :: binary()
```

# `salt`

```elixir
@type salt() :: binary()
```

# `sha1`

```elixir
@type sha1() :: :sha
```

# `sha2`

```elixir
@type sha2() :: :sha224 | :sha256 | :sha384 | :sha512
```

# `sha3`

```elixir
@type sha3() :: :sha3_224 | :sha3_256 | :sha3_384 | :sha3_512
```

# `derive`

```elixir
@spec derive(hash_fun(), input_key_material(), length(), salt(), info()) ::
  output_key_material()
```

Derives a key of a specific length using the specified hash function.

An optional salt (extract phase) and/or info message (expand phase)
can be supplied.

## Example

    iex> ActivityPub.Safety.HKDF.derive(:sha256, "some input", 16)
    <<47, 231, 129, 75, 82, 47, 198, 78, 55, 31, 167, 66, 15, 128, 63, 243>>

    iex> ActivityPub.Safety.HKDF.derive(:sha256, "some input", 16, "salt", "secret message")
    <<28, 213, 201, 204, 16, 226, 160, 120, 69, 47, 46, 58, 15, 255, 54, 52>>

# `expand`

```elixir
@spec expand(hash_fun(), pseudorandom_key(), length(), info()) ::
  output_key_material()
```

Expands a pseudorandom key to an output key material of a defined length.

## Example

    iex(1)> prk = ActivityPub.Safety.HKDF.extract(:sha256, "some input", "salt")
    iex(2)> ActivityPub.Safety.HKDF.expand(:sha256, prk, 16)
    <<227, 13, 8, 99, 198, 12, 203, 171, 124, 253, 132, 131, 59, 202, 95, 24>>

    iex(1)> prk = ActivityPub.Safety.HKDF.extract(:sha256, "some input", "salt")
    iex(2)> ActivityPub.Safety.HKDF.expand(:sha256, prk, 16, "secret message")
    <<28, 213, 201, 204, 16, 226, 160, 120, 69, 47, 46, 58, 15, 255, 54, 52>>

# `extract`

```elixir
@spec extract(hash_fun(), input_key_material(), salt()) :: pseudorandom_key()
```

Extract a psuedorandom key from an input key material.

## Example

    iex> ActivityPub.Safety.HKDF.extract(:sha256, "some input")
    <<130, 6, 35, 29, 160, 13, 100, 90, 127, 71, 104, 2, 139, 88, 204, 124, 201,
      141, 22, 223, 95, 189, 60, 4, 147, 6, 19, 196, 66, 139, 65, 153>>

    iex> ActivityPub.Safety.HKDF.extract(:sha256, "some input", "salt")
    <<165, 68, 136, 223, 19, 149, 73, 161, 172, 133, 175, 129, 14, 46, 132, 27, 219,
      137, 155, 191, 199, 9, 251, 100, 155, 173, 33, 97, 201, 250, 19, 92>>

---

*Consult [api-reference.md](api-reference.md) for complete listing*
