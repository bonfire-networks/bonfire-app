# `Bonfire.Common.HTTP.SSRF`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/http/ssrf.ex#L1)

Tesla middleware (and, with `attach/1`, a `Req` plugin) that refuses requests to private, loopback and other reserved addresses (Server-Side Request Forgery), using `ReqSSRF.check/2`. If a redirect middleware is added to the client, plug this after it, so every hop is checked.

A request for a service the admin configured (e.g. the search index) can skip the check with the `ssrf_check: false` option. Never pass it for a URL that comes from users or remote servers.

A `host:port` in the `:ssrf_allow_hosts` config of `:bonfire_common` (or set with `Process.put/2` in a test) skips the check for that request only, e.g. for another instance in a local multi-instance setup. Extra `ReqSSRF` options can be set in the `:ssrf` config.

# `attach`

A `Req` plugin that applies `check/1` to a request, on the first request and on every redirect hop (Req runs request steps again for each), e.g. `Req.get(url, plugins: [&Bonfire.Common.HTTP.SSRF.attach/1])`. A refused request returns `{:error, %ReqSSRF.BlockedError{}}`.

# `check`

Checks a URL the way this middleware does, for clients that don't go through `Bonfire.Common.HTTP` (e.g. libraries with their own HTTP client). Returns `:ok` or `{:error, reason}`.

# `resolve`

Resolves a host name for `ReqSSRF`'s `:resolver` option (set for every HTTP client that uses it in `Bonfire.Common.RuntimeConfig`), leaving link-local IPv6 addresses (`fe80::/10`) out of the answer.

`ReqSSRF` refuses a host when any one of its addresses is reserved, and some public servers have a link-local address in their DNS by mistake, next to their public one. Leaving it out is safe: connecting to a link-local IPv6 address takes the name of a network interface, which DNS can't give. All other addresses are passed on to be checked, and a host with only link-local ones counts as one that doesn't resolve, so it is still refused.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
