# `Bonfire.OpenID.API.MastoTokens.Adapter`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/web/api/masto_tokens_adapter.ex#L2)

OAuth token management endpoints:
- GET  /api/v1/tokens               - list the current user's tokens
- GET  /api/v1/tokens/:id           - get one token
- POST /api/v1/tokens/:id/invalidate - revoke one token

Tokens are OAuth infrastructure (Boruta), so this reads/writes the token store
directly via `Bonfire.OpenID.Provider.Tokens` rather than through GraphQL.

# `index`

List the current user's active access tokens (paginated, newest first).

# `invalidate`

Invalidate (revoke) a token owned by the current user.

# `show`

Get a single token owned by the current user.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
