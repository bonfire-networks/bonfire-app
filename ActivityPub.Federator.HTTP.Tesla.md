# `ActivityPub.Federator.HTTP.Tesla`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/http/tesla.ex#L1)

# `option`

```elixir
@type option() ::
  {:method, Tesla.Env.method()}
  | {:url, Tesla.Env.url()}
  | {:query, Tesla.Env.query()}
  | {:headers, Tesla.Env.headers()}
  | {:body, Tesla.Env.body()}
  | {:opts, Tesla.Env.opts()}
  | {:assigns, Tesla.Env.assigns()}
  | {:private, Tesla.Env.private()}
```

Options that may be passed to a request function. See `request/2` for detailed descriptions.

# `delete`

```elixir
@spec delete(Tesla.Env.client(), Tesla.Env.url(), [option()]) :: Tesla.Env.result()
```

Perform a DELETE request.

See `request/1` or `request/2` for options definition.

    delete("/users")
    delete("/users", query: [scope: "admin"])
    delete(client, "/users")
    delete(client, "/users", query: [scope: "admin"])
    delete(client, "/users", body: %{name: "Jon"})

# `delete!`

```elixir
@spec delete!(Tesla.Env.client(), Tesla.Env.url(), [option()]) ::
  Tesla.Env.t() | no_return()
```

Perform a DELETE request.

See `request!/1` or `request!/2` for options definition.

    delete!("/users")
    delete!("/users", query: [scope: "admin"])
    delete!(client, "/users")
    delete!(client, "/users", query: [scope: "admin"])
    delete!(client, "/users", body: %{name: "Jon"})

# `get`

```elixir
@spec get(Tesla.Env.client(), Tesla.Env.url(), [option()]) :: Tesla.Env.result()
```

Perform a GET request.

See `request/1` or `request/2` for options definition.

    get("/users")
    get("/users", query: [scope: "admin"])
    get(client, "/users")
    get(client, "/users", query: [scope: "admin"])
    get(client, "/users", body: %{name: "Jon"})

# `get!`

```elixir
@spec get!(Tesla.Env.client(), Tesla.Env.url(), [option()]) ::
  Tesla.Env.t() | no_return()
```

Perform a GET request.

See `request!/1` or `request!/2` for options definition.

    get!("/users")
    get!("/users", query: [scope: "admin"])
    get!(client, "/users")
    get!(client, "/users", query: [scope: "admin"])
    get!(client, "/users", body: %{name: "Jon"})

# `head`

```elixir
@spec head(Tesla.Env.client(), Tesla.Env.url(), [option()]) :: Tesla.Env.result()
```

Perform a HEAD request.

See `request/1` or `request/2` for options definition.

    head("/users")
    head("/users", query: [scope: "admin"])
    head(client, "/users")
    head(client, "/users", query: [scope: "admin"])
    head(client, "/users", body: %{name: "Jon"})

# `head!`

```elixir
@spec head!(Tesla.Env.client(), Tesla.Env.url(), [option()]) ::
  Tesla.Env.t() | no_return()
```

Perform a HEAD request.

See `request!/1` or `request!/2` for options definition.

    head!("/users")
    head!("/users", query: [scope: "admin"])
    head!(client, "/users")
    head!(client, "/users", query: [scope: "admin"])
    head!(client, "/users", body: %{name: "Jon"})

# `options`

```elixir
@spec options(Tesla.Env.client(), Tesla.Env.url(), [option()]) :: Tesla.Env.result()
```

Perform a OPTIONS request.

See `request/1` or `request/2` for options definition.

    options("/users")
    options("/users", query: [scope: "admin"])
    options(client, "/users")
    options(client, "/users", query: [scope: "admin"])
    options(client, "/users", body: %{name: "Jon"})

# `options!`

```elixir
@spec options!(Tesla.Env.client(), Tesla.Env.url(), [option()]) ::
  Tesla.Env.t() | no_return()
```

Perform a OPTIONS request.

See `request!/1` or `request!/2` for options definition.

    options!("/users")
    options!("/users", query: [scope: "admin"])
    options!(client, "/users")
    options!(client, "/users", query: [scope: "admin"])
    options!(client, "/users", body: %{name: "Jon"})

# `patch`

```elixir
@spec patch(Tesla.Env.client(), Tesla.Env.url(), Tesla.Env.body(), [option()]) ::
  Tesla.Env.result()
```

Perform a PATCH request.

See `request/1` or `request/2` for options definition.

    patch("/users", %{name: "Jon"})
    patch("/users", %{name: "Jon"}, query: [scope: "admin"])
    patch(client, "/users", %{name: "Jon"})
    patch(client, "/users", %{name: "Jon"}, query: [scope: "admin"])
    

# `patch!`

```elixir
@spec patch!(Tesla.Env.client(), Tesla.Env.url(), Tesla.Env.body(), [option()]) ::
  Tesla.Env.t() | no_return()
```

Perform a PATCH request.

See `request!/1` or `request!/2` for options definition.

    patch!("/users", %{name: "Jon"})
    patch!("/users", %{name: "Jon"}, query: [scope: "admin"])
    patch!(client, "/users", %{name: "Jon"})
    patch!(client, "/users", %{name: "Jon"}, query: [scope: "admin"])
    

# `post`

```elixir
@spec post(Tesla.Env.client(), Tesla.Env.url(), Tesla.Env.body(), [option()]) ::
  Tesla.Env.result()
```

Perform a POST request.

See `request/1` or `request/2` for options definition.

    post("/users", %{name: "Jon"})
    post("/users", %{name: "Jon"}, query: [scope: "admin"])
    post(client, "/users", %{name: "Jon"})
    post(client, "/users", %{name: "Jon"}, query: [scope: "admin"])
    

# `post!`

```elixir
@spec post!(Tesla.Env.client(), Tesla.Env.url(), Tesla.Env.body(), [option()]) ::
  Tesla.Env.t() | no_return()
```

Perform a POST request.

See `request!/1` or `request!/2` for options definition.

    post!("/users", %{name: "Jon"})
    post!("/users", %{name: "Jon"}, query: [scope: "admin"])
    post!(client, "/users", %{name: "Jon"})
    post!(client, "/users", %{name: "Jon"}, query: [scope: "admin"])
    

# `put`

```elixir
@spec put(Tesla.Env.client(), Tesla.Env.url(), Tesla.Env.body(), [option()]) ::
  Tesla.Env.result()
```

Perform a PUT request.

See `request/1` or `request/2` for options definition.

    put("/users", %{name: "Jon"})
    put("/users", %{name: "Jon"}, query: [scope: "admin"])
    put(client, "/users", %{name: "Jon"})
    put(client, "/users", %{name: "Jon"}, query: [scope: "admin"])
    

# `put!`

```elixir
@spec put!(Tesla.Env.client(), Tesla.Env.url(), Tesla.Env.body(), [option()]) ::
  Tesla.Env.t() | no_return()
```

Perform a PUT request.

See `request!/1` or `request!/2` for options definition.

    put!("/users", %{name: "Jon"})
    put!("/users", %{name: "Jon"}, query: [scope: "admin"])
    put!(client, "/users", %{name: "Jon"})
    put!(client, "/users", %{name: "Jon"}, query: [scope: "admin"])
    

# `query`

```elixir
@spec query(Tesla.Env.client(), Tesla.Env.url(), Tesla.Env.body(), [option()]) ::
  Tesla.Env.result()
```

Perform a QUERY request.

See `request/1` or `request/2` for options definition.

QUERY (RFC 10008) is a safe and idempotent method that carries the query
in the request body. It is not related to the `:query` option, which sets
URL query parameters.

    query("/users", %{name: "Jon"})
    query("/users", %{name: "Jon"}, query: [scope: "admin"])
    query(client, "/users", %{name: "Jon"})
    query(client, "/users", %{name: "Jon"}, query: [scope: "admin"])
    

# `query!`

```elixir
@spec query!(Tesla.Env.client(), Tesla.Env.url(), Tesla.Env.body(), [option()]) ::
  Tesla.Env.t() | no_return()
```

Perform a QUERY request.

See `request!/1` or `request!/2` for options definition.

QUERY (RFC 10008) is a safe and idempotent method that carries the query
in the request body. It is not related to the `:query` option, which sets
URL query parameters.

    query!("/users", %{name: "Jon"})
    query!("/users", %{name: "Jon"}, query: [scope: "admin"])
    query!(client, "/users", %{name: "Jon"})
    query!(client, "/users", %{name: "Jon"}, query: [scope: "admin"])
    

# `request`

```elixir
@spec request(Tesla.Env.client(), [option()]) :: Tesla.Env.result()
```

Perform a request.

## Options

- `:method` - the request method, one of [`:head`, `:get`, `:delete`, `:trace`, `:options`, `:post`, `:put`, `:patch`, `:query`]
- `:url` - either full url e.g. "http://example.com/some/path" or just "/some/path" if using `Tesla.Middleware.BaseUrl`
- `:query` - a keyword list or nested map of query params, e.g. `[page: 1, per_page: 100]`
- `:headers` - a keyword list of headers, e.g. `[{"content-type", "text/plain"}]`
- `:body` - depends on used middleware:
    - by default it can be a binary
    - if using e.g. JSON encoding middleware it can be a nested map
    - if adapter supports it it can be a Stream with any of the above
- `:opts` - custom, per-request middleware or adapter options
- `:assigns` - per-request user data, see `t:Tesla.Env.assigns/0`
- `:private` - per-request data reserved for libraries and middleware,
  see `t:Tesla.Env.private/0`

## Examples

    ExampleApi.request(method: :get, url: "/users/path")

    ExampleApi.get("/users", query: [username: "John Smith"], opts: [query_encoding: &Plug.Conn.Query.encode/1])

    # use shortcut methods
    ExampleApi.get("/users/1")
    ExampleApi.post(client, "/users", %{name: "Jon"})

# `request!`

```elixir
@spec request!(Tesla.Env.client(), [option()]) :: Tesla.Env.t() | no_return()
```

Perform request and raise in case of error.

This is similar to `request/2` behaviour from Tesla 0.x

See `request/2` for list of available options.

# `trace`

```elixir
@spec trace(Tesla.Env.client(), Tesla.Env.url(), [option()]) :: Tesla.Env.result()
```

Perform a TRACE request.

See `request/1` or `request/2` for options definition.

    trace("/users")
    trace("/users", query: [scope: "admin"])
    trace(client, "/users")
    trace(client, "/users", query: [scope: "admin"])
    trace(client, "/users", body: %{name: "Jon"})

# `trace!`

```elixir
@spec trace!(Tesla.Env.client(), Tesla.Env.url(), [option()]) ::
  Tesla.Env.t() | no_return()
```

Perform a TRACE request.

See `request!/1` or `request!/2` for options definition.

    trace!("/users")
    trace!("/users", query: [scope: "admin"])
    trace!(client, "/users")
    trace!(client, "/users", query: [scope: "admin"])
    trace!(client, "/users", body: %{name: "Jon"})

---

*Consult [api-reference.md](api-reference.md) for complete listing*
