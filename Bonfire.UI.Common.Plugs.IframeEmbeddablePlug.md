# `Bonfire.UI.Common.Plugs.IframeEmbeddablePlug`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/iframe_embeddable_plug.ex#L1)

Removes the default `x-frame-options: SAMEORIGIN` header set by
`put_secure_browser_headers` and replaces it with a CSP `frame-ancestors`
directive, allowing this page to be embedded in iframes from external origins.

Configure allowed origins via the `IFRAME_ALLOWED_ORIGINS` env var (default: `'self'`). Set to `*` to allow any origin, or a space-separated list of origins.

This is a CSP source list, so it is deliberately more permissive than the same env var's other consumer, `Bonfire.UI.Common.EmbedOrigins.allowed?/1` — letting a page *frame* us is not the same as trusting it with a bearer token.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
