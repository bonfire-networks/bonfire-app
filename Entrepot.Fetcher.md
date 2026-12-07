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

## The optional stream callback

`fetch_stream(uri, opts)` gives `{:ok, stream}` or `{:error, reason}`. `Entrepot.Upload.stream/2` calls it, passing `opts[:fetch_opts]` as `opts`, so a storage can write the body chunk by chunk without holding it whole.

The stream may raise while it is read (a body that ends incomplete, a size cap, a refusal partway). A caller must not take a halted stream for a whole body. A fetcher without this callback is fetched whole with `fetch/2`.

# `fetch`

```elixir
@callback fetch(URI.t(), keyword()) :: {:ok, binary()} | {:error, term()}
```

# `fetch_stream`
*optional* 

```elixir
@callback fetch_stream(URI.t(), keyword()) :: {:ok, Enumerable.t()} | {:error, term()}
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
