# `Bonfire.Me.Users.Reindex`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/users/reindex.ex#L1)

(Re)indexes all local users into the search index, in batches.

Implements the `EctoSparkles.DataMigration` behaviour to reuse its batched (keyset by `id`),
throttled runner — rather than hand-rolling pagination. Trigger it directly with `reindex/1`
(optionally `origin: :local | :remote | :all`), or as part of a full search backfill via
`Bonfire.Search.Indexer.reindex_from_db/1` (it registers as a `Bonfire.Common.ReindexModule` to be discovered by `Bonfire.Search.Indexer`).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
