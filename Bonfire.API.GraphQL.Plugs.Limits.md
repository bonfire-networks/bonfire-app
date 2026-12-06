# `Bonfire.API.GraphQL.Plugs.Limits`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/plugs/limits_plug.ex#L2)

Refuses abusive requests to the GraphQL endpoint before Absinthe sees them: too many requests from one IP (429), too many queries in one JSON batch (400), and schema introspection by a guest when public introspection is off (401).

Use after `Bonfire.API.GraphQL.Plugs.GraphQLContext`, so the signed-in user is known.

Tunables (see `Bonfire.API.GraphQL.RuntimeConfig` and the `:graphql` entry of `:bonfire, :rate_limit`):
- `config :bonfire_api_graphql, :max_batch` (default 10 queries per request)
- `config :bonfire_api_graphql, :public_introspection` (default: on, except in prod)

# `call`

# `init`

# `public_introspection?`

Whether guests may read the schema (`__schema`/`__type` queries and `GET /api/schema`).

# `signed_in?`

Whether the request was made by a signed-in user (a token with no user, as an app-only client token, counts as a guest).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
