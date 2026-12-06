# `Entrepot.Fetcher`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/fetcher.ex#L1)

Fetches the body of a `URI` for the `Entrepot.Upload` implementation of `URI`.

A fetcher is a module that implements this behaviour. `Entrepot.Fetchers.Httpc` is the default. A fetcher decides how the request is made, and so which hosts, redirects and body sizes it accepts.

Set the fetcher for all calls:

    config :entrepot, :uri_fetcher, MyApp.MyFetcher

The older `{module, function}` pair still works: `config :entrepot, :uri_fetcher, {MyApp.Fetch, :body}` calls `MyApp.Fetch.body(uri)` with the `%URI{}` only.

## The callback

`fetch(uri, opts)` gets the `%URI{}` and a keyword list of options, and gives one of these.

  * `{:ok, body}`: the body of the response, as a binary.
  * `{:error, reason}`: the fetch failed.

`Entrepot.Upload.contents/1` passes an empty `opts`.

# `fetch`

```elixir
@callback fetch(URI.t(), keyword()) :: {:ok, binary()} | {:error, term()}
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
