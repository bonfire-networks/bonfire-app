# `Bonfire.Search.Workers.IndexWorker`
[🔗](https://github.com/bonfire-networks/bonfire_search/blob/main/lib/workers/index_worker.ex#L3)

Batched Meilisearch indexing that uses Oban itself as the buffer.

Each published/federated object enqueues one job carrying its prepared
document, with a short debounce delay. When the first job of a debounce
window runs, it *sweeps* every sibling job for the same index that is still
waiting, indexes the whole set in **one** Meilisearch task, and cancels the
swept siblings so they don't run again.

Why: a single-document `documentAdditionOrUpdate` on a large Meili index
triggers an index-wide word/prefix rebuild (~seconds) whose cost is ~fixed
regardless of how many documents are in the task. Collapsing N per-object
jobs into one Meili task pays that fixed cost once per batch instead of once
per document — without a separate buffer table (Oban's own durable job table
is the buffer; restarts resume it automatically).

# `enqueue`

Buffer a prepared indexable doc for `index` by enqueuing a debounced job.

# `queue_configured?`

Whether the `search_index` Oban queue is actually configured.

If it isn't, jobs are still inserted but nothing ever runs them — the buffer
grows and nothing gets indexed, silently. Callers use this to fail loudly at
boot instead. Never raises (boot-safe).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
