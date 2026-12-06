# `Bonfire.Common.HTTP`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/http/http.ex#L1)

Module for building and performing HTTP requests.

# `t`

```elixir
@type t() :: Bonfire.Common.HTTP
```

# `delete`

Makes a DELETE request

see `request/5`

# `ensure_ready`

# `get`

Makes a GET request.

See `request/5` for options and return values

# `get_body`

Fetches a URL's body, with the same options as `request/5` (e.g. `follow_redirects:`).

Returns `{:ok, body}` only for a 200 answer with a binary body, `{:error, {:unexpected_status, status}}` for any other status, the request's error as it is, and `{:error, :unexpected_response}` (logged) for any other result.

# `get_cached`

# `get_cached_body`

Like `get_body/3`, cached, but returns the body or `nil` (a failed fetch is cached for a short time only, as an error tuple).

# `max_body_bytes`

The size over which a response body is refused: the `:max_body_bytes` option of a request, else `config :bonfire_common, :http, max_body_bytes: …` (10 MB by default).

# `patch`

Makes a PATCH request

see `request/5`

# `post`

Makes a POST request

see `request/5`

# `put`

Makes a PUT request

see `request/5`

# `request`

Builds and perform http request.

# Arguments:
`method` - :get, :post, :put, :delete
`url`
`body`
`headers` - a keyworld list of headers, e.g. `[{"content-type", "text/plain"}]`
`options` - custom, per-request middleware or adapter options, among them:
  - `:follow_redirects` - a number of redirects to follow (none are followed by default). Every hop goes through the same checks as the first request (private address check, body size cap, TLS fallback), and more hops than the number is an error.
  - `:max_body_bytes` - the size over which a response body is refused

# Returns:
`{:ok, %Tesla.Env{}}` or `{:error, error}`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
