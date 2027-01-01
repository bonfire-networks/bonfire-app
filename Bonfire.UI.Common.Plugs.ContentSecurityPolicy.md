# `Bonfire.UI.Common.Plugs.ContentSecurityPolicy`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/content_security_policy.ex#L1)

Adds to the response's `content-security-policy` header the directives that cannot break a page, and sends the script policy as `content-security-policy-report-only`, so a browser logs what an enforced policy would block without blocking it.

Enforced: no plugins (`object-src 'none'`), no `<base>` hijack, forms only post to this instance, and images, media and frames only over https (remote avatars, media and oEmbed come from other servers). Report-only: scripts only from this instance and the CDNs the app loads from. It stays report-only until the inline scripts and handlers are gone, because an enforced policy that allows them would protect little.

`form-action` also covers the redirects that follow a form post, so an external one goes through a local page that forwards by itself (see `Bonfire.UI.Common.ExternalForward`).

Use after `put_secure_browser_headers`. Directives already in the header (Phoenix's `base-uri` and `frame-ancestors`, or a route's own policy) are kept, only missing ones are added. A plug that sets a directive of its own afterwards uses `put_directive/4`, so it does not replace the rest of the policy.

Extra sources for `img-src` and `media-src` can be set in config: `config :bonfire_ui_common, Bonfire.UI.Common.Plugs.ContentSecurityPolicy, extra_media_sources: ["http://localhost:8080"]` (a list of source strings, empty by default). It is for local services on plain http, such as a media provider's image proxy in development. Production needs none, because `https:` is already allowed. Like the other enforced directives, it does not replace an `img-src` or `media-src` that is already in the header.

The script sources can be set in config: `config :bonfire_ui_common, :csp_script_sources, ["'self'", "https://example.local"]`.

# `call`

# `delete_directive`

Removes one directive of a policy header (the enforced one unless named), keeping the others.

# `init`

# `put_directive`

Sets one directive of a policy header (the enforced one unless named), replacing that directive if it is there and keeping the others.

# `reporting_endpoints`

The `Reporting-Endpoints` header value naming the report group, or `nil` when the base URL is not https (browsers ignore the header otherwise).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
