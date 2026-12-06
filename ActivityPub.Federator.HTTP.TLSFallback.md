# `ActivityPub.Federator.HTTP.TLSFallback`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/http/tls_fallback.ex#L1)

Repeats a request whose TLS 1.3 handshake `:ssl` refused with `unexpected_message`, through `Tesla.Adapter.Mint` with TLS 1.3 middlebox compatibility mode off. It remembers the host (`ActivityPub.Instances.get_host_cache/2`, key `:tls_compat`), so later requests to it go through Mint directly.

Some servers (eg. h2o) answer OTP's first key share with a HelloRetryRequest and then skip the compatibility ChangeCipherSpec that `:ssl` waits for. Every other host keeps the default handshake. Mint opens one connection per request, with the proxy and transport options of the configured Finch adapter's default pool, and verifies the peer as usual.

Plug it last, next to the adapter, so that redirects, retries and the other middleware wrap the repeated request too.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
