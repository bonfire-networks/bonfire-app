# `Bonfire.WordPress.Identities`
[🔗](https://github.com/bonfire-networks/bonfire_wordpress/blob/main/lib/identities/identities.ex#L1)

Which user here each of a WordPress site's authors is (the `bonfire_wordpress_author` table), so a sync can bring an author's posts in as the user an export import made for them. The site's REST API names a post's author by id only, never by email, which is what the export import finds or makes users by.

One row per site and author id. A site is keyed as `Bonfire.WordPress.Sync.site_key/1` writes it, so `http://` and `https://`, or a trailing slash, are the same site.

# `link`

Records `user` as the author with id `author_id` on `site`, replacing who it was before. Does nothing without a site or an id.

# `user_for`

The user here for the author with id `author_id` on `site`, or nil.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
