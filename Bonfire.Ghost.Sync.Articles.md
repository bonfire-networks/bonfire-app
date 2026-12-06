# `Bonfire.Ghost.Sync.Articles`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/sync/articles.ex#L1)

One-off backfill of **historical** Ghost articles into Bonfire posts.

Webhooks (`Bonfire.Ghost.Workers.ArticleWebhookWorker`) keep articles in sync going forward, but posts published *before* webhooks were configured never got imported. This module paginates the Ghost API (preferring the Admin API, which returns full `html` for gated posts too, and falling back to the Content API) and runs each published article through the same import path as webhooks — `Bonfire.Ghost.EmbedHelper.import_article/2` — so the configured author, group/topic routing, tag filter, and topic-matching all apply identically.

Unlike the passive webhook auto-import, this is an **explicit operator action** and therefore does *not* gate on the `[:bonfire_ghost, :auto_import_articles]` toggle. It still honors every other import setting.

Re-running is safe: `import_article/2` upserts by canonical URL, so an already-imported article is updated in place rather than duplicated (and unlike webhooks, articles rejected by the tag filter are skipped, never hidden).

Returns `{:ok, summary}` where `summary` counts successful upserts, articles skipped by the configured tag filter, and per-article errors (a single bad article never aborts the whole backfill), or `{:error, reason}` when a page fetch fails (so the Oban job retries) or Ghost has no credentials at all.

Progress is also written to `Bonfire.Common.Cache` after every imported article (see `status/0`) so the settings page can show what the background job is doing.

# `sync_summary`

```elixir
@type sync_summary() :: %{
  synced: non_neg_integer(),
  filtered: non_neg_integer(),
  errors_count: non_neg_integer(),
  errors: [{String.t(), term()}]
}
```

# `clear_status`

Forgets the stored backfill status (mainly for tests).

# `format_reason`

Human-readable rendering of an error reason for the settings UI.

# `put_status`

Overwrites the backfill status shown on the settings page. Returns the map.

Every write also stamps `:updated_at`, which the settings UI uses as a heartbeat: an
in-flight status whose heartbeat is minutes old means the job died or hung, so the UI
can say so (and re-enable the sync button) instead of showing a spinner forever.

# `status`

Current backfill status for the settings UI, or nil when none ran recently.

A map with `:state` (`:queued` | `:running` | `:retrying` | `:done` | `:failed`) plus
progress counters (`:page`, `:synced`, `:filtered`, `:errors_count`), a capped
`:errors` list of `%{article: label, reason: string}`, the `:current` article label,
timestamps (including the `:updated_at` heartbeat — see `put_status/1`), and — when
set by the Oban worker after a failed attempt — `:reason`, `:attempt` and
`:max_attempts`.

# `sync_all`

```elixir
@spec sync_all(keyword()) :: {:ok, sync_summary()} | {:error, term()}
```

Fetches every published Ghost article (paginated) and imports each one.

Prefers the Admin API (full `html` for gated posts too), falling back to the Content API when only Content credentials are configured.

Import-related `opts` are forwarded to `EmbedHelper.import_article/2`. Worker-only checkpoint options are consumed here and never forwarded to the importer.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
