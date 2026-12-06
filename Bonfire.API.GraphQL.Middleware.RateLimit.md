# `Bonfire.API.GraphQL.Middleware.RateLimit`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/middleware/rate_limit.ex#L2)

Absinthe middleware that applies rate limiting to specific fields/mutations.

The bucket atom (e.g. `:forms`, `:api`) is passed as middleware opts and must
match a key under `:bonfire, :rate_limit` config.

Skips automatically when the call originates from an internal AbsintheClient
call (e.g. Masto API adapters), so the Masto API pipeline's own rate limit
is the only one that counts for those requests.

# TODO: consider per-operation or complexity-based budgets in the future

# `call`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
