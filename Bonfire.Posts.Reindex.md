# `Bonfire.Posts.Reindex`
[🔗](https://github.com/bonfire-networks/bonfire_posts/blob/main/lib/reindex.ex#L1)

(Re)indexes posts into the search index, in batches.

Implements `EctoSparkles.DataMigration` (so it reuses the batched, keyset-paginated, throttled
runner) and registers as a `Bonfire.Common.ReindexModule` so it runs as part of a full search
backfill via `Bonfire.Search.reindex_all/1`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
