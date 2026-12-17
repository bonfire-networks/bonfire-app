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

Like `get/3`, cached by URL for 12 hours unless `expire:` or `expire_hr:` says otherwise. `request_options:` are passed on to the request (see `request/5`), e.g. `[ssrf_check: false]` for a service the admin configured.

# `get_cached_body`

Like `get_body/3`, cached, but returns the body or `nil` (a failed fetch is cached for a short time only, as an error tuple). `request_options:` are passed on to the request, as in `get_cached/2`, and `headers:` are sent with it (eg. a `user-agent`, which some APIs require). The cache key is the URL alone, so two calls for the same URL with different headers share one cached body: pass a `cache_key:` when the headers change the answer.

# `get_stream`

Fetches a URL and returns `{:ok, %{status: status, headers: headers, body: body}}` as soon as the headers are in, with `body` a lazy stream of the response body's chunks, read one at a time as they are asked for. The caller picks where it goes (`Enum.into(File.stream!(path))`, a converter's stdin, an upload…). Same options as `request/5` (the private address check, `follow_redirects:` and `max_body_bytes:` apply as there), and:

  - `:check_headers` - a function of the final response's status and headers (after any redirects), returning `:ok` or `{:error, reason}`. On an error the connection is closed, no stream is returned, and `{:error, reason}` is returned. A function that raises gives an error tuple the same way.
  - `:deadline` - milliseconds for the whole download, the wait for the headers and for the consumer included

A status the caller did not expect (e.g. one outside 200 to 299) comes back as it is, with an empty body and its connection already closed. A body that ends incomplete (a failed read, the size limit, the deadline) raises `Bonfire.Common.HTTP.Error` while the stream is read, so a halt never stands for a whole body: a consumer must not rescue it and go on with what it has. The stream can be read by any process, and a caller that dies closes the connection (a reader then gets the error while it reads). A request that was refused, or that failed, returns the error as `request/5` does. An adapter that returns a whole body (e.g. the mocked one in tests) gives a one-element stream.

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
