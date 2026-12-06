# `Bonfire.Files.UriFetcher`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/uri_fetcher.ex#L1)

The `:entrepot, :uri_fetcher` of Bonfire: fetches the body of a `%URI{}` through `Bonfire.Common.HTTP`, which refuses a private or loopback host (unless allowlisted in `:ssrf_allow_hosts`) on every hop, caps the body size, and here follows a few redirects.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
