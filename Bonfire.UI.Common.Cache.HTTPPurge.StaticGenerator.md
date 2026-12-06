# `Bonfire.UI.Common.Cache.HTTPPurge.StaticGenerator`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/static_generator/http_purge_static_generator.ex#L1)

HTTP cache purge adapter for `Bonfire.UI.Common.StaticGenerator`.

Deletes pre-generated static HTML files from disk so they are re-generated
on the next request. Pairs with `Bonfire.UI.Common.MaybeStaticGeneratorPlug`,
which writes the static file when this adapter is active and the response
carries a `surrogate-key` header (i.e. `purgeable: true`).

## How it maps purge calls to files

- `bust_urls/1` — deletes `<dest>/<url>/index.html` (and `.gz`/`.br` companions) for each URL path.
- `bust_tags/1` — treats each tag as a path prefix and deletes all
  `index.html` files (and `.gz`/`.br` companions) under `<dest>/<tag>/**`.

The destination path is read from `Bonfire.UI.Common.StaticGenerator.dest_path/0`
so both modules always agree on where files are stored.

# `bust_tags`

Deletes all cached static files whose path starts with the given tag,
and evicts matching memory cache entries.

Tags are treated as URL path prefixes, so `"gen_avatar"` purges all cached
avatar files, and `"gen_avatar/alice"` purges just Alice's cached avatar.

# `bust_urls`

Deletes the cached static file and any memory cache entry for each URL path.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
