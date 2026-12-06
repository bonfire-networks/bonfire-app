# `Bonfire.UI.Common.Cache.HTTPPurge.Cloudflare`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/cache/http_purge/cloudflare.ex#L1)

HTTP cache purge adapter for Cloudflare.

Configured via `CLOUDFLARE_ZONE_ID` and `CLOUDFLARE_API_TOKEN` env vars,
resolved at startup in `Bonfire.Common.RuntimeConfig`. The API token must
have the "Cache Purge" permission.

Note: Cloudflare does not cache HTML by default — you need a Cache Rule
set to "Cache Everything" for the paths you want cached.

## Skip the cache for signed-in users

Add a second Cache Rule below the "Cache Everything" one (later rules override earlier ones), so requests with the `_bonfire_key` session cookie go to Bonfire (see `Bonfire.UI.Common.CacheControlPlug` for why):

- Expression: `(http.cookie contains "_bonfire_key")`
- Cache eligibility: "Bypass cache"

# `bust_tags`

# `bust_urls`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
