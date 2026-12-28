# `Bonfire.UI.Common.MaybeStaticGeneratorPlug`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/static_generator/maybe_static_generator_plug.ex#L1)

Plug that serves cacheable public pages from a oneor two tier cache for unauthenticated guests, before the request reaches Phoenix routing:

1. **Memory cache** (Cachex) — fastest path. Only active when `memory_cache_threshold` is configured (default: disabled). Pages are promoted from disk to memory after reaching the threshold hit count.
2. **Disk cache** (`Plug.Static`) — serves pre-generated HTML files from `priv/static/public/<path>/index.html`. Always active for unauthenticated requests.

If both tiers miss (or are bypassed for authenticated users / non-empty query strings), the plug passes through to the normal Phoenix/LiveView pipeline unchanged.

Static files must be pre-generated via `Bonfire.UI.Common.StaticGenerator.generate/2` (or the Oban batch job) for the disk tier to serve anything. Optionally, when `purgeable: true` is set on the pipeline/route definition, a `before_send` hook also writes fresh unauthenticated responses to disk automatically, keeping the cache warm on cache misses.

## Configuration

    config :bonfire_ui_common, Bonfire.UI.Common.MaybeStaticGeneratorPlug,
      # Number of disk-cache hits before a page is promoted to the in-memory cache.
      # Set to nil or 0 (default) to disable the memory cache tier entirely.
      memory_cache_threshold: 10,
      # How long a page stays in the memory cache after promotion (default: 5 minutes).
      memory_cache_ttl: :timer.minutes(5),
      # How long the per-URL hit counter lives (default: 1 hour).
      memory_hits_ttl: :timer.hours(1)

# `call`

# `init`

# `maybe_forget_guest_timezone`

Drops a guest's time zone (`Bonfire.UI.Common.Plugs.ClientTimezonePlug`), as the page may be saved here or by a CDN, and served to guests in other zones.

# `maybe_make_request_path_static`

# `maybe_register_cache_writer`

Registers a before_send hook to write the response body to the static cache when the StaticGenerator purge adapter is active (configured via HTTPPurge adapters, or Process.put in tests), but only for unauthenticated responses that carry a surrogate-key header (set by CacheControlPlug, purgeable: true).

# `maybe_serve_static`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
