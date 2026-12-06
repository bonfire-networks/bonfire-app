# `Bonfire.Ghost.EmbedHelper`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/embed_helper.ex#L1)

Helpers for creating Bonfire thread anchors from Ghost articles.

# `find_topic_for_article`

Finds the unique child topic whose exact username or normalized display name matches an article's primary Ghost tag.

The supplied group must already be loaded. Returns `{:error, :not_found}` when the article has no primary tag, no child topic matches, or multiple topic names normalize to the same slug.

# `get_post_for_article`

Finds an already-imported Bonfire post for a Ghost article without creating or updating anything.

The embedding page's URL is checked first. When that does not match and Ghost is configured, the article is fetched only to resolve its canonical URL before looking up the existing import. Article creation belongs to the webhook importer or the explicit historical backfill, never to page navigation.

# `hide_article`

Hides (instance-wide) the Bonfire post for a Ghost article, without deleting
it — so any attached comment thread is preserved. Accepts an article map or a
canonical URL. Reversed by re-publishing (see `import_article/2`).

# `import_article`

Creates or updates a Bonfire Post from an already-fetched Ghost article map
(e.g. the `post.current` object delivered by a Ghost webhook).

Upserts by canonical URI: if a post already exists for `article["url"]` it is
updated (and un-hidden, in case it was previously unpublished); otherwise a
new post is created. Author is resolved via the shared fallback chain (see
`resolve_author/2`).

Returns `{:ok, post}` on success, `{:ok, :filtered_out}` when a configured Ghost tag filter intentionally skips the article, or `{:error, reason}` otherwise.

Opts:
  - `on_filtered` — what to do when the tag filter rejects the article: `:hide` (default) hides any existing post instance-wide, which is the webhook "the article no longer qualifies, retract it" semantics; `:skip` leaves existing posts untouched (used by the historical backfill, which sweeps every article and must not retroactively hide posts created via other paths).

# `tier_circles_for_article`

The `ghost_tier:*` circle ids a restricted article should be shared with, based on
its Ghost `visibility`:

  - `"tiers"`   → the circles named after each slug in `article["tiers"]`
  - `"paid"`    → all tier circles whose stored type is `"paid"`
                  (fallback: all tier circles if none carry type info, e.g. pre-A4 sync)
  - `"members"` → all `ghost_tier:*` circles
  - anything else → `[]`

Warns (and skips) when a referenced tier slug has no synced circle yet.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
