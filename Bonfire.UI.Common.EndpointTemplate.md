# `Bonfire.UI.Common.EndpointTemplate`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/endpoint_template.ex#L1)

# `cors_origin`

# `echo_ws_subprotocol`

Echoes the first offered subprotocol on a 101, as browsers require; nothing for a blank offer or any other status.

# `secure_url?`

Whether a public URL config (the endpoint's `url` options) is https, on any port: port 443 counts as https, as it does everywhere else the public URL is built. The session cookie is only sent over https then.

# `session_cookie?`

Whether the request PRESENTED a session cookie: a free header check, no fetch/HMAC.

Since guests are kept cookieless (see `Bonfire.UI.Common.session_logged_in?/1`), cookie
presence ≈ logged in (or mid-auth flow), used by the overload shed plug's guest tier and to
gate session writes like `save_accept_header` so they never MINT a cookie.

# `session_options`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
