# `Bonfire.OpenID.Client`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/client/client.ex#L1)

# `all_redirect_uris`

All redirect URIs this instance may use as an OAuth client: one per configured sign-in provider, then each path in `config :bonfire_open_id, :client_redirect_paths` (e.g. the live account migration callback), prefixed with this instance's base URL.

The paths must be on this instance (relative, starting with `/`). A server that checks redirect URIs against the client document refuses any route not listed here.

# `authorization_server_metadata`

Reads a server's OAuth metadata (RFC 8414) from `/.well-known/oauth-authorization-server` on the origin of `server_url` (any URL on the server, e.g. an actor's), and returns it as `{:ok, map}`, with at least `authorization_endpoint` and `token_endpoint`.

The server's address usually comes from a user, so the private-address check is on: a server on a private address is refused with `{:error, {:ssrf, reason}}` and never called. Metadata whose `issuer` is not that origin is refused (RFC 8414 §3.3), as is metadata missing either endpoint.

It reads only that document: not OpenID Connect discovery (`/.well-known/openid-configuration`, see `discovery_document_uri/1`), not endpoints an ActivityPub actor declares, and not an issuer with a path (whose metadata RFC 8414 puts at `/.well-known/oauth-authorization-server/<path>`).

# `authorize_url`

The authorize URL to send a user to (RFC 6749 §4.1.1), from a config map: `authorize_uri`, `redirect_uri`, `scope`, `response_type` (default `"code"`) and `client_id` (default this instance's client document URL, `cimd_client_id/0`), with the `state` given. With a `code_challenge` (from `pkce_pair/0`) it asks for PKCE with S256, and the caller keeps the verifier for `exchange_code/3`.

It doesn't check that the server supports what it asks for (a client document URL as `client_id`, PKCE): read that from `authorization_server_metadata/1` when it matters.

# `cimd_client_id`

The CIMD client_id URL for this Bonfire instance.
Used as `client_id` when this instance acts as an OAuth client to other servers.

# `cimd_document`

The CIMD document for this instance as an OAuth client.
Served at `/.well-known/oauth-client`.

# `discovery_document_uri`

Where a provider's OpenID Connect discovery document lives, given its issuer. OpenID Connect Discovery 1.0 defines this as the issuer plus `/.well-known/openid-configuration`, so an issuer is all a provider has to publish. Returns nil for a blank issuer, so a caller can `||` it with an explicitly configured URL.

    iex> Bonfire.OpenID.Client.discovery_document_uri("https://provider.example")
    "https://provider.example/.well-known/openid-configuration"

# `exchange_code`

Exchanges an authorization code for tokens at `token_uri` (RFC 6749 §4.1.3) and returns the token data, e.g. `{:ok, %{"access_token" => ...}}`. It signs nobody in: the caller does what it needs with the token.

Options:
- `redirect_uri:` the redirect URI the authorize request used. Most servers require it.
- `client_id:` defaults to this instance's client document URL (`cimd_client_id/0`), as a public client. A server that doesn't accept client document URLs needs a `client_id` it issued.
- `client_secret:` sent in the request body when given. HTTP Basic authentication (`client_secret_basic`) is not supported, so a server that requires it refuses the exchange.
- `code_verifier:` the PKCE verifier (RFC 7636) from `pkce_pair/0`, when the authorize URL carried its challenge.
- `scope:`, and `grant_type:` (default `"authorization_code"`).
- `ssrf_check:` on by default, so a token endpoint on a private address is refused with `{:error, {:ssrf, reason}}` and never called. Pass `false` only for an endpoint the admin configured, never for one from a user or a remote server.

A JSON or a form-encoded answer is read. An answer with no `access_token` comes back as `{:error, answer}`, e.g. `{:error, %{"error" => "invalid_grant"}}`, and a failed request as `{:error, reason}`. It doesn't refresh tokens.

# `link_provider_alias`

# `link_provider_token`

# `oauth2_providers`

# `open_id_connect_providers`

# `pkce_pair`

A new PKCE pair (RFC 7636) as `{verifier, challenge}`, with the S256 method: the challenge goes in the authorize URL with `code_challenge_method=S256`, and the verifier, kept on this server, goes with the code exchange (`exchange_code/3`'s `code_verifier:`). The verifier is 64 URL-safe characters, within the 43 to 128 that RFC 7636 allows. The plain method is not offered.

# `provider_config`

# `providers`

# `providers_authorization_urls`

# `providers_for`

# `providers_storing_tokens`

Providers whose tokens are kept on the link, as strings: ORCID, Zenodo, and any provider configured with `store_tokens: true`.

# `scrub_stored_provider_tokens`

Removes provider tokens from links saved before `link_provider_alias/4` dropped them, except for `providers_storing_tokens/0`.

# `trusted_oauth2_email_providers`

OAuth2 providers (which have no `email_verified` claim) trusted to link a sign-in to an existing local account by matching email, as strings. Empty by default: any other provider never links by email.

# `user_external_url`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
