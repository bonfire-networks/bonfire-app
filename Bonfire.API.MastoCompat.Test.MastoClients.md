# `Bonfire.API.MastoCompat.Test.MastoClients`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/testing/masto_clients.ex#L2)

What each Mastodon client app sends at login and needs back, read from the app's source (link per profile), for tests that replay an app against the API.

# `non_null`

Every field some client needs non-null in `entity`: what `MastoSchema` checks on top of the spec.

# `problems`

The ways `json` (one `entity`) breaks `profile`'s rules, as a list of messages; empty when it's fine.

# `profiles`

# `scopes`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
