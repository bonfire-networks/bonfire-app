# `Bonfire.UI.Common.Cache.HTTPPurge.Nginx`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/cache/http_purge/nginx.ex#L1)

HTTP cache purge adapter for Nginx.

Sends `PURGE` requests to the Nginx instance configured via `NGINX_URL`
(defaults to `http://localhost:80`).

> #### Base nginx is not supported {: .warning}
> The standard `nginx` package has no `PURGE` support. You need either:
> - The free [`ngx_cache_purge`](https://github.com/FRiCKLE/ngx_cache_purge) module by FRiCKLE — included in `nginx-extras` on Debian/Ubuntu, or added via the official [nginx modules build system](https://github.com/nginx/docker-nginx/blob/master/modules/README.md) for Docker deployments.
> - Nginx Plus (commercial).

Nginx Plus users can also use this adapter — `PURGE` method and wildcard
syntax are identical. The commercial `purger=on` option in `proxy_cache_path` is not required; it only affects background disk cleanup speed.

## Tag-based purging

`bust_tags/1` sends a wildcard `PURGE` request per tag (e.g. tag `"post-123"` → `PURGE /post-123*`). Surrogate keys set via `surrogate-key` / `cache-tag` headers should therefore correspond to URL path prefixes. Matching entries are removed from the cache immediately; disk files are reclaimed on next access or natural expiry.

## Skip the cache for signed-in users

Add these to the `location` that has `proxy_cache`, so requests with the `_bonfire_key` session cookie go to Bonfire and their responses are not stored (see `Bonfire.UI.Common.CacheControlPlug` for why):

    proxy_cache_bypass $cookie__bonfire_key;
    proxy_no_cache     $cookie__bonfire_key;

The double underscore is the `$cookie_` prefix plus the leading `_` of the cookie name.

# `bust_tags`

# `bust_urls`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
