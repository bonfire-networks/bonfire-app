# `Bonfire.API.GraphQL.Middleware.EnsureAuthorizedAPIClient`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/middleware/ensure_authorized_api_client.ex#L2)

Absinthe middleware that requires the request to be made by an authenticated user (session, Phoenix.Token bearer, or OAuth2 user token).

A token with no user (a `client_credentials` token, which belongs to an app only) is a guest: it passes only the fields marked `meta public: true`.

A request carrying an OAuth token also needs the `write` scope, or a `write:*` scope, for a mutation. Reads are unchanged, and so are session and Phoenix.Token requests, which carry no OAuth token.

Applied automatically to all root query and mutation fields (see `middleware/3` below, called from the schema) except:
- GraphQL introspection fields (`__schema`, `__type`, `__typename`)
- Fields explicitly marked with `meta public: true` (the pre-login account flows, and what a guest can read in the web UI, which stays subject to boundaries)

The Mastodon API adapters call the resolvers with a `current_user` in the context, so they pass as authenticated users.

# `call`

# `middleware`

Adds this middleware in front of a root query or mutation field's own middleware, unless the field is public or an introspection field.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
