# `Bonfire.API.MastoCompat.Schemas.Relationship`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/schemas/relationship.ex#L2)

Mastodon Relationship schema - represents relationship between two accounts

# `defaults`

Returns the default values for a Relationship

# `new`

Creates a new Relationship by merging attrs with defaults

# `restrictions`

Mastodon's `blocking` and `muting` from Bonfire's ghost and silence: a block is both (a full block also silences), a mute is silence alone; a ghost alone is neither, as `/blocks` and `/mutes` list them. The one rule for every builder of a Relationship.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
