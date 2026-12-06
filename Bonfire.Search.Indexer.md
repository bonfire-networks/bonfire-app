# `Bonfire.Search.Indexer`
[🔗](https://github.com/bonfire-networks/bonfire_search/blob/main/lib/indexer.ex#L3)

# `host`

# `index_name`

# `init_index`

# `init_indexes_on_startup`

# `main_facets`

# `main_searcheable_fields`

# `maybe_delete_object`

# `maybe_delete_object_all_indexes`

# `maybe_index_object`

# `maybe_queue_or_index`

Main entry point for indexing. Either queues the document for batched indexing
(if the adapter opts in via `batch_indexing?/0`) or indexes synchronously.
Pass `wait_for_indexing: true` in config to force the synchronous path (useful in tests).

# `own_bucket_only_types`

Index types that are searched only by their own type, and left out of the mixed search, so they don't rank among posts: hashtags, which the All tab searches apart for its chips.

# `prepare_indexable_object`

Format an object (or list) into the map(s) sent to the search index.

Public so the batched indexer (`Bonfire.Search.Workers.IndexWorker`) can put
the *final* indexable map in the Oban job. Already-formatted maps (those
carrying `"id"` or `"index_type"`) pass through unchanged, so re-feeding a
buffered doc through `maybe_index_object/2` in the worker is a safe no-op.

# `reindex_from_db`

Backfills the search index with existing data by running every registered reindex module
(see `Bonfire.Common.ReindexModule`) — e.g. users (`Bonfire.Me.Users.ReindexLocal`) and posts
(`Bonfire.Posts.Reindex`). Each indexes its objects in throttled, keyset-paginated batches.

Needed after enabling search or switching adapters (e.g. Meilisearch → Sonic), since indexes only
receive objects created/updated *after* the adapter is active. Run in production via:

    bin/bonfire rpc 'Bonfire.Search.Indexer.reindex_from_db()'

## Options
  * `:only` — run only the given reindex module(s), e.g. `only: Bonfire.Posts.Reindex`
  * `:origin` — passed to each module to scope what's indexed, e.g. `origin: :remote` (users/posts)
  * `:async` — run in the background (default `true`)

Any other options are passed through to each module's `reindex/1` (and on to its `base_query/1`).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
