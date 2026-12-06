# `Bonfire.API.GraphQL.Plugs.RequireMastoScope`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/web/require_masto_scope_plug.ex#L1)

Enforces the OAuth scopes of an access token on the Mastodon-compatible write endpoints (every non-GET/HEAD request), so a token granted only `read` cannot change anything.

Which scope an endpoint needs follows the Mastodon API documentation (`write:follows`, `write:favourites`, `write:statuses`, ...). The parent scope `write` always suffices. Requests without a bearer token (the session of the web UI) are left to the usual session checks, as in `Bonfire.OpenID.Plugs.Authorize.require_token_scope/2`.

Use it in a pipeline after the authorization has been loaded.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
