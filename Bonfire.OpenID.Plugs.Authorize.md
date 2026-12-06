# `Bonfire.OpenID.Plugs.Authorize`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/web/plugs/authorize.ex#L1)

# `authorize`

# `authorized_scopes?`

# `load_authorization`

# `maybe_load_authorization`

# `require_token_scope`

Requires one of the acceptable scopes when a user token is supplied, preserving session-only access.

Call after authorization and current-user loading. List accepted scopes explicitly, including any parent scope; for example, `["write:statuses", "write"]` permits publishing. Invalid credentials and app-only tokens cannot fall back to a session.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
