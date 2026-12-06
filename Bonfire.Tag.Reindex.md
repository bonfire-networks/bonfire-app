# `Bonfire.Tag.Reindex`
[🔗](https://github.com/bonfire-networks/bonfire_tag/blob/main/lib/reindex.ex#L1)

(Re)indexes hashtags into the search index, in batches.

Implements `EctoSparkles.DataMigration` (so it reuses the batched, keyset-paginated, throttled runner) and registers as a `Bonfire.Common.ReindexModule` so it runs as part of a full search backfill via `Bonfire.Search.Indexer.reindex_from_db/1`. Needed for hashtags made before search was on, or before hashtags were indexed.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
