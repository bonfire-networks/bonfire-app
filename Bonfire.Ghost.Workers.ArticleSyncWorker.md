# `Bonfire.Ghost.Workers.ArticleSyncWorker`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/workers/article_sync_worker.ex#L1)

Oban worker for the one-off Ghost **article** backfill.

Mirrors `Bonfire.Ghost.Workers.MemberSyncWorker`: the settings page enqueues a single job so the request stays fast and the (potentially long, paginated) import runs in the background with Oban's retries.

Delegates to `Bonfire.Ghost.Sync.Articles.sync_all/1`, which imports every published Ghost article through the same path as webhooks. Unlike the webhook worker this is an explicit operator action, so it does **not** gate on the `[:bonfire_ghost, :auto_import_articles]` toggle.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
