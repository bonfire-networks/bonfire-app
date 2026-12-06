# `Bonfire.WordPress.API`
[🔗](https://github.com/bonfire-networks/bonfire_wordpress/blob/main/lib/api.ex#L1)

A WordPress site's public REST API (`/wp-json/wp/v2/`), which needs no key for published posts. Requests go through `Bonfire.Common.HTTP`, so the SSRF guard applies.

# `changed_posts`

The posts and podcast episodes on `site` changed since `since` (a `DateTime`, or nil for all), as normalised posts for `Bonfire.WordPress.Posts.import_post/2`, paging 100 at a time. Each post's author is only its id on the site, since the API gives no email.

# `published_links`

The links of every post and podcast episode `site` publishes, paging 100 at a time (ids and links only), for telling which imported posts it no longer has. An error unless the whole list was had: a site without the podcast plugin has no podcast route (a 404), but any other failure leaves the list incomplete.

# `rendered_bodies`

The rendered bodies (`content.rendered`, after WordPress has run its shortcodes, blocks and paragraphs) of up to 100 posts of a REST type (eg. `"posts"`, `"podcast"`) on `site`, in one request, as `%{id => html}`.

# `uploads`

The uploads `tags` show (`{src, upload id}` from `Bonfire.WordPress.Uploads.img_tags/1`), as `Bonfire.WordPress.Uploads` entries, through one request to `site`'s media for all the ids they name (none when they name none), and the `src` of each other image.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
