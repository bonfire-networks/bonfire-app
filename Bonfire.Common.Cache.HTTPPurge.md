# `Bonfire.Common.Cache.HTTPPurge`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/cache/http_purge/http_purge.ex#L1)

Behaviour for HTTP cache purge adapters (Varnish, Nginx, Cloudflare, etc.).

Adapters and credentials are resolved once at startup in
`Bonfire.Common.RuntimeConfig` and stored in application config under
`config :bonfire_common, Bonfire.Common.Cache.HTTPPurge`.

# `bust_tags`

```elixir
@callback bust_tags([String.t()]) :: :ok | {:error, term()}
```

Purge all cached responses tagged with any of the given cache tags.

# `bust_urls`

```elixir
@callback bust_urls([String.t()]) :: :ok | {:error, term()}
```

Purge one or more URL paths from the CDN/proxy cache.

# `adapters`

Return the list of configured adapter modules.

# `bust_http_tags`

Purge all responses tagged with any of the given cache tags from all configured
HTTP cache adapters (fire-and-forget).

## Example

    bust_http_tags(["post-123", "user-456"])

# `bust_http_urls`

Purge a list of URL paths (or single URL path) from all configured HTTP cache adapters (fire-and-forget).

## Example

    bust_http_urls(["/posts/123", "/feed"])

# `config`

Return a config value for the given key.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
