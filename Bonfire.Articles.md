# `Bonfire.Articles`
[🔗](https://github.com/bonfire-networks/bonfire_articles/blob/main/lib/articles.ex#L1)

Long-form Articles.

Articles are a distinct, indexable type (`Bonfire.Articles.Article`, a
`Needle.Virtual` with its own `table_id`) that reuse essentially all of
`Bonfire.Posts`' logic — querying, publishing (same epic), reading, search,
counts — by passing `schema: Article` through. Only what's genuinely unique to
articles lives here: the schema and the ActivityPub `Article` federation.

# `ap_publish_activity`

Federate an Article out as an AP `Article` (see `Bonfire.Posts.ap_publish_activity/4`).

# `ap_receive_activity`

Receive an incoming AP `Article` and create a local Article (see `Bonfire.Posts.ap_receive_activity/4`).

# `count_total`

# `delete`

# `federation_module`

# `indexing_object_format`

Formats an article for the search index. Reuses `Bonfire.Posts.indexing_object_format/1` (articles share the `PostContent` mixin) but stamps the Article `index_type` so articles are classified correctly. Dispatched to by `Bonfire.Search.Indexer.prepare_indexable_object/1` via the `ContextModule` registry, which routes `Article` structs here (not to `Bonfire.Posts`).

# `list_by`

# `list_paginated`

# `list_recent`

The most recent of all known articles (the `:articles` feed), for the "Recent Articles" widget. Cached for 1h, once for guests and once for everyone signed in, each loaded as that circle (`Bonfire.Boundaries.Circles.query_as_circle/1`) rather than as one user, so nobody's restricted articles reach anyone else; the widget then drops what each viewer may not see, eg. from someone they blocked. The key is built once by `recent_cache_key/2` so the load and any reset always agree. Pass the standard `:cache` opt (`cache: :refresh` busts + recomputes — the widget's refresh button).

# `publish`

Publishes an article (see `Bonfire.Posts.publish/1`).

# `publish`

# `query`

# `query_module`

# `query_paginated`

# `read`

Fetch an article by id, if permitted (see `Bonfire.Posts.read/2`).

# `recent_cache_key`

Cache key for `list_recent/3`, the same for everyone signed in, and another for guests. Used by both the loader and any reset, so they can't drift.

# `schema_module`

# `search`

# `to_ap_article`

Reshapes the AP object built by `Bonfire.Posts` (a `Note`) into an `Article`: sets
`type`, derives a `summary`, embeds a Mastodon-compatible `preview` Note, and adds
a `url`. Wired into the post federation pipeline via the `:ap_object_transform` hook.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
