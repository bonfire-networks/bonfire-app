# `Bonfire.UI.Common.Plugs.MaybeCSRFPlug`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/maybe_csrf_plug.ex#L1)

Applies CSRF protection only for authenticated requests.

Used in the `:browser_or_cacheable` pipeline to allow unauthenticated responses
to be cached without CSRF tokens embedded in the HTML, while authenticated users
still get proper CSRF tokens so the LiveView socket can connect.

Auth state is detected via:
  * the session (`:current_user_id` key) — standard cookie-based auth; and
  * a valid `bonfire_embed_token` query param — cross-origin iframe embeds
    where third-party cookies are blocked. The token represents a completed
    login and will authenticate the LV at mount, so the HTML response needs
    a CSRF token for the LV socket to connect.

Auth state is detected without loading the user into conn assigns, keeping
token auth scoped to the LV/socket boundary.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
