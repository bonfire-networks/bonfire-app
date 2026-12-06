# `Bonfire.OpenID.Client`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/client/client.ex#L1)

# `all_redirect_uris`

All redirect URIs this instance may use as an OAuth client (across all configured providers).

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

# `link_provider_alias`

# `link_provider_token`

# `oauth2_providers`

# `open_id_connect_providers`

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
