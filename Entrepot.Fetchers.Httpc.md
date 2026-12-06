# `Entrepot.Fetchers.Httpc`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/fetchers/httpc.ex#L1)

The default `Entrepot.Fetcher`. It fetches the URI with `:httpc`, which does not restrict the target host, the redirects or the size of the body. It gives up after 15 seconds.

Set another fetcher with `config :entrepot, :uri_fetcher, MyApp.MyFetcher` if the URIs come from users.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
