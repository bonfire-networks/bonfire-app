# `Bonfire.Gatherings.Reindex`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/migrations/reindex.ex#L1)

(Re)indexes events into the search index, in batches, eg. those made before events were indexed.

Implements `EctoSparkles.DataMigration` (so it reuses the batched, keyset-paginated, throttled runner) and registers as a `Bonfire.Common.ReindexModule` so it runs as part of a full search backfill via `Bonfire.Search.reindex_all/1`, as `Bonfire.Posts.Reindex` does for posts.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
