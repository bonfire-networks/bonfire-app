# `Bonfire.OpenID.Provider`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/provider/provider.ex#L1)

# `alg_supported`

# `enabled?`

Whether this instance runs its own sign-in service for other apps (OAuth and OpenID Connect provider). Its endpoints, and every place that advertises them, follow this.

# `normalize_response_type`

Maps the grant-type spellings some clients send as a `response_type` onto the real thing. Lives here because `response_types_supported` used to advertise exactly these values, which is where clients got them. Any other value passes through for Boruta to validate, including an already-valid `code`.

# `oauth_authorization_server_data`

# `openid_configuration_data`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
