# `Bonfire.UI.Common.CacheControlPlug`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/cache_control_plug.ex#L1)

Plug for setting HTTP cache-control headers on public (unauthenticated) responses, and for tagging responses with surrogate keys for targeted CDN purging. 

## Options

- `purgeable: true` — declare that relevant mutations for this page call
  `Bonfire.Common.Cache.bust_http_*` on write. Enables longer default TTLs
  because stale content can be explicitly evicted. Defaults to `false`.
- `ttl:` — explicit browser max-age in seconds (overrides ENV and purgeable defaults). HTML responses ignore it: browsers always revalidate them, see `revalidate_html/2`
- `cdn_ttl:` — explicit s-maxage in seconds (overrides ENV and purgeable defaults)
- `swr:` — explicit stale-while-revalidate in seconds (overrides ENV default)

## Default TTLs

Without purging (`purgeable: false`, the safe default — content may go stale):
- Browser `max-age`: `CACHE_PAGE_TTL` (default: 1 minute)
- CDN `s-maxage`: `CACHE_PAGE_CDN_TTL` (default: same as browser TTL)

With purging (`purgeable: true` — stale content will be evicted on write):
- Browser `max-age`: `CACHE_PURGEABLE_PAGE_TTL` (default: 5 minutes)
- CDN `s-maxage`: `CACHE_PURGEABLE_CDN_TTL` (default: 1 hour)

Shared:
- `stale-while-revalidate`: `CACHE_PAGE_SWR` (default: 30 seconds)

## Usage

> #### Do not add CSRF protection to guest-cacheable responses {: .warning}
> CSRF protection writes a session cookie, which must never be stored in a shared cache. The `:browser_or_cacheable` pipeline applies CSRF protection only to authenticated requests; this plug marks those responses `private, no-store` and preserves their session writes.

> #### A shared cache must skip signed-in requests {: .warning}
> A CDN or proxy cache keys guest pages by URL only, so it answers a signed-in user with the guest copy before the request reaches Bonfire: they look signed out, and "Sign in" sends them back to the same page. Configure it to skip the cache when the request has the `_bonfire_key` session cookie. Guests never get that cookie, so the guest hit rate stays the same. See `Bonfire.UI.Common.Cache.HTTPPurge.Nginx`, `Bonfire.UI.Common.Cache.HTTPPurge.Varnish` and `Bonfire.UI.Common.Cache.HTTPPurge.Cloudflare` for the rules.

    # Conservative — no purging on mutations for this page
    plug Bonfire.UI.Common.CacheControlPlug

    # Longer TTLs — mutations call bust_http_* on write
    plug Bonfire.UI.Common.CacheControlPlug, purgeable: true

    # Explicit TTLs
    plug Bonfire.UI.Common.CacheControlPlug, ttl: 120, cdn_ttl: 3600

To tag a response with surrogate keys for targeted purging:

    conn |> Bonfire.UI.Common.CacheControlPlug.tag_response(["post-#{post.id}"])

# `call`

# `init`

# `tag_response`

Set Surrogate-Key (Varnish xkey) and Cache-Tag (Cloudflare) headers on a conn.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
