# `Needle.UID`
[🔗](https://github.com/bonfire-networks/needle_uid/blob/main/lib/needle_uid.ex#L1)

[![hex.pm](https://img.shields.io/hexpm/v/needle_uid)](https://hex.pm/packages/needle_uid)
[hexdocs](https://hexdocs.pm/needle_uid)

Hybrid prefixed UUIDv7 and ULID data type for Ecto (using [pride](https://github.com/bonfire-networks/pride) and [needle_ulid](https://github.com/bonfire-networks/needle_ulid))

## Installation

```elixir
{:needle_uid, git: "https://github.com/bonfire-networks/needle_uid", branch: "main"}
```

## Copyright and License

Copyright (c) 2024 Bonfire contributors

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

# `cast`

Casts an encoded string to ID. Transforms outside data into runtime data.

Used to (potentially) convert your data into an internal normalized representation which will be part of your changesets. It also used for verifying that something is actually valid input data for your type.

# `cast!`

Same as `cast/1` but raises `Ecto.CastError` on invalid arguments.

# `dump`

Converts an encoded ID into a binary. Used to get your data ready to be written to the database. Transforms anything (outside data or runtime data) into database column data

# `dump!`

# `generate`

# `is_pride?`

# `is_ulid?`

Takes a string and returns true if it is a valid ULID (Universally Unique Lexicographically Sortable Identifier).

## Examples
    iex> is_ulid?("01J3MQ2Q4RVB1WTE3KT1D8ZNX1")
    true

    iex> is_ulid?("invalid_ulid")
    false

# `is_uuid?`

Takes a string and returns true if it is a valid Object ID or Prefixed UUID (Universally Unique Identifier).

## Examples
    iex> is_uuid?("550e8400-e29b-41d4-a716-446655440000")
    true

    > is_pride?("test_3TUIKuXX5mNO2jSA41bsDx") and is_uuid?("test_3TUIKuXX5mNO2jSA41bsDx")
    true

    iex> is_uuid?("invalid_uuid")
    false
    

# `load`

Converts a binary ID into an encoded string. Transforms database column data into runtime data.

# `synthesise!`

translates alphanumerics into a sentinel ID value

# `timestamp`

Returns the timestamp of an encoded or unencoded UID, in milliseconds since the Unix epoch.

Works for ULIDs and for UUIDv7, both of which carry a 48-bit millisecond field in their first
six bytes. Other UUID versions have no such field and are rejected rather than returning a
meaningless number.

## Examples

    iex> Needle.UID.timestamp("0188a516-bc8c-7c5a-9b68-12651f558b9e")
    {:ok, 1686396910732}

A ULID minted at the same instant reports the same timestamp, as both encode it in the
same leading 48 bits:

    iex> Needle.UID.timestamp("01H2JHDF4CP8FCK4SMXPHW2N5J")
    {:ok, 1686396910732}

    iex> Needle.UID.timestamp("7232b37d-fc13-44c0-8e1b-9a5a07e24921")
    {:error, "Not a UUIDv7"}

    iex> Needle.UID.timestamp("not-a-uuid")
    {:error, "Not recognised as a valid UUID or ULID"}

# `type`

The underlying schema type.

# `valid?`

Takes a string and returns true if it is a valid UUID or ULID.

## Examples
    iex> valid?("01J3MQ2Q4RVB1WTE3KT1D8ZNX1")
    true

    iex> valid?("550e8400-e29b-41d4-a716-446655440000")
    true

    > is_pride?("test_3TUIKuXX5mNO2jSA41bsDx") and is_uuid?("test_3TUIKuXX5mNO2jSA41bsDx")
    true

    iex> valid?("invalid_id")
    false

---

*Consult [api-reference.md](api-reference.md) for complete listing*
