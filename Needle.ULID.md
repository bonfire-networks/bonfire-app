# `Needle.ULID`
[🔗](https://github.com/bonfire-networks/needle_ulid/blob/main/lib/needle_ulid.ex#L1)

[![hex.pm](https://img.shields.io/hexpm/v/needle_ulid)](https://hex.pm/packages/needle_ulid)
[hexdocs](https://hexdocs.pm/needle_ulid)

A ULID datatype and some postgres support for ULID operations (`min` and `max` functions and aggregates)

Originally forked from
[ecto-ulid](https://github.com/TheRealReal/ecto-ulid) but the internals have been replaced with a dependency on [ex_ulid](https://github.com/omgnetwork/ex_ulid) 

## Installation

```elixir
{:needle_ulid, git: "https://github.com/bonfire-networks/needle_ulid", branch: "main"}
```

## Copyright and License

Copyright (c) 2021 Bonfire contributors.
Copyright (c) 2018 The RealReal, Inc.
Copyright (c) 2020 needle_ulid contributors.

Licensed under the terms of the MIT License.

Permission is hereby granted, free of charge, to any person obtaining
a copy of this software and associated documentation files (the
"Software"), to deal in the Software without restriction, including
without limitation the rights to use, copy, modify, merge, publish,
distribute, sublicense, and/or sell copies of the Software, and to
permit persons to whom the Software is furnished to do so, subject to
the following conditions:

The above copyright notice and this permission notice shall be
included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE
LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

# `as_uuid`

# `bingenerate`

Generates a binary ULID.

If a value is provided for `timestamp`, the generated ULID will be for the provided timestamp.
Otherwise, a ULID will be generated for the current time.

Arguments:

* `timestamp`: A Unix timestamp with millisecond precision.

# `bintimestamp`

# `cast`

Casts a 26-byte encoded string to ULID or a 16-byte binary unchanged

# `cast!`

Same as `cast/1` but raises `Ecto.CastError` on invalid arguments.

# `decode`

# `dump`

Converts a Crockford Base32 encoded ULID into a binary.

# `dump!`

# `embed_as`

# `encode`

# `encoded_randomness`

Returns the randomness portion of the encoded ulid

# `encoded_timestamp`

Returns the timestamp portion of the encoded ulid

# `equal?`

# `generate`

Generates a Crockford Base32 encoded ULID.

If a value is provided for `timestamp`, the generated ULID will be for the provided timestamp.
Otherwise, a ULID will be generated for the current time.

Arguments:

* `timestamp`: A Unix timestamp with millisecond precision.

# `load`

Converts a binary ULID into a Crockford Base32 encoded string.

# `synthesise!`

translates alphanumerics into a sentinel ulid value

# `timestamp`

Returns the timestamp of an encoded or unencoded ULID

# `type`

The underlying schema type.

# `valid?`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
