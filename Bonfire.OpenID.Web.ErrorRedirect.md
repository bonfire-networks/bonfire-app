# `Bonfire.OpenID.Web.ErrorRedirect`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/web/error_redirect.ex#L1)

Builds the redirect URL for a Boruta authorization `%Error{}`.

Boruta's `Error.redirect_to_url/1` concatenates `?` onto the redirect URI, which corrupts
callbacks that already carry a query string. Query-format errors are merged into the
existing query instead; fragment-format errors are unaffected and stay with Boruta.

# `url`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
