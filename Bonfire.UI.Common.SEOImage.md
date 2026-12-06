# `Bonfire.UI.Common.SEOImage`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/seo_image.ex#L1)

# `absolute_url`

Ensure an image path/URL is absolute, as required by social crawlers/unfurlers.

Note `generate_path/6` returns a bare relative path (no leading `/`), and can
return `nil`/`false`, so `Bonfire.Common.URIs.based_url/2` is not a substitute.

# `custom_instance_icon?`

Returns whether an instance icon is customized rather than one of Bonfire's bundled defaults.

# `generate_path`

Returns the relative path of the generated link-preview card (Open Graph image) for a post, rendering it first if it does not exist yet.

Returns `nil` when the `Image` library is not part of the build (`WITH_IMAGE_VIX`, off in the default prod Docker images) or when rendering fails. The caller then has no post-specific image, so the page's `og:image` falls back to the instance icon.

# `instance_icon_url`

Returns the configured instance icon as a crawler-compatible absolute URL. SVG icons are rendered once to a square PNG.

# `maskable_icon_url`

A maskable variant of an icon `social_icon_url/2` rendered: the icon inside the middle 80% (the safe zone Android's round and squircle masks keep) on an opaque `:background`, rendered once next to the source PNG. `nil` for any other icon, or when it can't be rendered. Memoised like `social_icon_url/2`, failures included, so a broken render isn't retried on every manifest request.

# `social_icon_url`

Returns an absolute social-preview icon URL for the given icon path/URL.

An SVG source, or a raster too small to be accepted as an `og:image`, is rendered once to a
square transparent PNG under `/data/uploads/instance/seo` and served from there; anything
else is returned as a plain absolute URL. Any failure falls back to the original URL rather
than emitting nothing.

Results are memoised, so this stays cheap on the render path — see `@resolve_cache_ttl`.

## Options
  * `:cache_dir` / `:public_path` - where rendered PNGs are written and served from
  * `:fetch_source` - a 1-arity fetcher to use instead of `Bonfire.Common.HTTP`
  * `:always_render` - render a raster big enough to use as-is too, so the result is always a 512px PNG of known size (the PWA manifest needs one); an icon hosted elsewhere stays as-is
  * plus anything `Bonfire.Common.Cache.maybe_apply_cached/3` understands (e.g. `cache: false`)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
