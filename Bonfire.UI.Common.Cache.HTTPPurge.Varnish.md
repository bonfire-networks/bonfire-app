# `Bonfire.UI.Common.Cache.HTTPPurge.Varnish`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/cache/http_purge/varnish.ex#L1)

HTTP cache purge adapter for Varnish.

Configured via `VARNISH_URL` env var (default: `http://localhost:80`),
which is resolved at startup in `Bonfire.Common.RuntimeConfig`.

Tag-based purging (`bust_tags/1`) requires the `xkey` vmod and is not
implemented here — extend if your Varnish setup supports it.

## Skip the cache for signed-in users

Pass requests with the `_bonfire_key` session cookie straight to Bonfire (see `Bonfire.UI.Common.CacheControlPlug` for why):

    sub vcl_recv {
      if (req.http.Cookie ~ "(^|; *)_bonfire_key=") {
        return (pass);
      }
    }

# `bust_tags`

# `bust_urls`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
