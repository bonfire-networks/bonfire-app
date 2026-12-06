# `Bonfire.UI.Common.EmbedOrigins`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/embed_origins.ex#L1)

The `IFRAME_ALLOWED_ORIGINS` allowlist, parsed the same way for both of its consumers — which need deliberately different strictness:

  * `frame_ancestors/0` returns the raw value for the CSP `frame-ancestors` directive (`Bonfire.UI.Common.Plugs.IframeEmbeddablePlug`). That's a CSP *source list*, so schemes, ports, wildcards and `'self'` are all meaningful there.
  * `allowed?/1` decides whether to mint a long-lived embed bearer token for a `go` URL after login (`Bonfire.UI.Me.LoginController`). That's an authorization decision about one concrete URL, so it does a strict full-origin match (scheme + host + port) and won't mint over plaintext.

Format: space-separated origins, e.g. `"https://blog.example.com https://www.example.org"`. A bare hostname or `host:port` is read as https. A default port is equivalent to writing it out (`https://x` == `https://x:443`). CSP-only values like `*` or `'self'` never authorise minting.

# `allowed?`

Whether `url`'s origin is on the allowlist, strictly enough to mint an embed token for.

Compares scheme + host + port. Requires `https`, except for local development hosts.

# `frame_ancestors`

The raw `frame-ancestors` source list (CSP semantics). Defaults to `'self'`.

# `host_allowed?`

Whether `url`'s HOST is on the allowlist — a host-only match (any scheme, port or path).

Deliberately looser than `allowed?/1` (which is for minting bearer tokens and so does a strict
full-origin, https-only match): this decides whether a guest-loaded embed may create a thread
anchor for a URL, which only needs the operator to have approved the domain. CSP-only values
like `*` or `'self'` still never qualify (they aren't concrete hosts).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
