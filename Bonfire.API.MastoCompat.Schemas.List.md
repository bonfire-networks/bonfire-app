# `Bonfire.API.MastoCompat.Schemas.List`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/schemas/list.ex#L1)

Schema definition for Mastodon List entity.

Mastodon Lists allow users to organize accounts they follow into
named groups for creating custom timelines.

In Bonfire, Lists map to Circles.

# `defaults`

Returns the default values for a Mastodon List.

Includes Mastodon 4.x fields:
- `replies_policy`: Show replies in the list timeline ("followed", "list", or "none")
- `exclusive`: Whether list members are hidden from home timeline

# `new`

Creates a new List map with defaults merged with provided attributes.

# `required_fields`

Required fields for a valid Mastodon List.

# `validate`

Validates that a List has all required fields.

Returns `{:ok, list}` if valid, `{:error, {:missing_fields, fields}}` otherwise.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
