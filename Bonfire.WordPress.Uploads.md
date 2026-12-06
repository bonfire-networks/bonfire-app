# `Bonfire.WordPress.Uploads`
[🔗](https://github.com/bonfire-networks/bonfire_wordpress/blob/main/lib/uploads.ex#L1)

The uploads a WordPress post shows in its body, as entries for `Bonfire.WordPress.Posts.import_post/2` (its `images`), whether they come from an export's attachments (`Bonfire.WordPress.Import.WXR`) or the site's media API (`Bonfire.WordPress.API`): one entry per upload, at the largest size the post shows it, with each `src` that shows it, every URL of its sizes, and its alt text, caption and description.

# `absolute_url`

An `<img src>` as an absolute URL on `site` (a protocol-relative one as `https`), or nil for one relative to its page.

# `entry`

An upload's entry from what the site has for it: `id`, the `url` and `width` it's shown at, its `media_type`, its `sizes` (`{url, width}` of the original and each size WordPress made), and its `alt`, `caption`, `description` and `title`, as text or HTML. Each of the alt text, caption and description is kept only when it adds something to the ones before it (WordPress often repeats the alt text as the caption, and the caption or the title as the description). The title is left out: it's the file's name more often than not.

# `group`

The entries for what a post shows, from `shown`, a list of `{upload id, src, url, width, source}` (one per `<img>` found to show that upload, `url` the absolute URL of the size it shows, `width` that size's): one per upload, at the largest size shown, with each `src` that shows it. `to_entry` makes an upload's entry from its `source`, id, URL and width (see `entry/1`).

# `img_alts`

The alt text of each `<img>` in `html` that has one, by its `src`.

# `img_tags`

Each `<img>` in `html` once, in order, as `{src, upload id}`, the id from the `wp-image-<id>` class WordPress gives an image it inserts (nil without one).

# `scheme_forms`

A URL with each scheme (`https` and `http`), since a site's posts often link its own files with either.

# `url_key`

A URL as a key whatever its scheme (its host and path), or nil.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
