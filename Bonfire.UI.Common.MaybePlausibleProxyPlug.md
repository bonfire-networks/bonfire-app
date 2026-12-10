# `Bonfire.UI.Common.MaybePlausibleProxyPlug`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/maybe_plausible_proxy_plug.ex#L1)

Proxies the Plausible analytics script and `/api/event` endpoint when enabled via the `:bonfire_ui_common, :plausible_proxy` config (see `Bonfire.UI.Common.RuntimeConfig`). The script is cached for an hour.

Re-implemented instead of delegating to `PlausibleProxy.Plug`: that library forwards all of Plausible's upstream response headers (including `Content-Length`), which combined with the one Plug/Cowboy sets produces a duplicate `Content-Length`. A strict reverse proxy (e.g. Traefik) rejects that as invalid and returns `502`. Here we forward only safe headers.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
