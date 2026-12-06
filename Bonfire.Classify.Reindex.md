# `Bonfire.Classify.Reindex`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/reindex.ex#L1)

(Re)indexes groups, topics and other categories into the search index, in batches.

Implements `EctoSparkles.DataMigration` (so it reuses the batched, keyset-paginated, throttled runner) and registers as a `Bonfire.Common.ReindexModule` so it runs as part of a full search backfill via `Bonfire.Search.Indexer.reindex_from_db/1`. Needed for categories made before search was on, and for those indexed before the index was picked from what a guest may see of them.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
