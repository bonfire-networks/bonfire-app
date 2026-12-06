# `ActivityPub.Federator.HTTP`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/http/http.ex#L1)

Module for building and performing HTTP requests.

# `t`

```elixir
@type t() :: ActivityPub.Federator.HTTP
```

# `delete`

Makes a DELETE request

see `ActivityPub.Federator.HTTP.http_request/5`

# `get`

Makes a GET request

see `ActivityPub.Federator.HTTP.http_request/5`

# `http_request`

Builds and perform http request.

# Arguments:
`method` - :get, :post, :put, :delete
`url`
`body`
`headers` - a keyworld list of headers, e.g. `[{"content-type", "text/plain"}]`
`options` - custom, per-request middleware or adapter options

# Returns:
`{:ok, %Tesla.Env{}}` or `{:error, error}`

# `max_body_bytes`

The size over which a response body is refused (`config :activity_pub, :http, max_body_bytes: …`, 10 MB by default). Also the `:max_body_bytes` option of a request.

# `post`

Makes a POST request

see `ActivityPub.Federator.HTTP.http_request/5`

# `put`

Makes a PUT request

see `ActivityPub.Federator.HTTP.http_request/5`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
