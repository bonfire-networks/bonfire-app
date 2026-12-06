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

---

*Consult [api-reference.md](api-reference.md) for complete listing*
