# `Bonfire.OpenID.Provider.AccessTokens`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/provider/access_tokens.ex#L1)

Custom AccessTokens adapter that issues long-lived tokens (1 year) for standard
OAuth scopes (Mastodon-compatible) and short-lived tokens when `offline_access`
scope is requested (standard OAuth 2.0 flow).

In both cases we issue a refresh token whenever the grant asks for one (Boruta
decides this via `options[:refresh_token]`, set by e.g. the authorization_code
grant), so native apps always have a recovery path. See bonfire-app#1806: not
issuing a refresh token for Mastodon clients (which don't request
`offline_access`) left them with no way to recover once the token was gone.

# `get_by`

Finds an access token by `value:` or `refresh_token:`, as `Boruta.Ecto.AccessTokens.get_by/1` does, and gives `nil` for a token whose OAuth client no longer exists, so a request with it is refused (401) rather than crashing.

Boruta caches a token it reads from the database with its client, and its cache only takes a token that has one, so it raises a `FunctionClauseError` in `Boruta.Ecto.TokenStore.put/1` for such a token. That error alone is rescued here. Limit: the token isn't cached, so each request with it reads the database again until it is deleted.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
