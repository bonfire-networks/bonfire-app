# `Bonfire.Ghost.Workers.ArticleWebhookWorker`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/workers/article_webhook_worker.ex#L1)

Oban worker that processes Ghost `post.*` webhooks asynchronously, importing
articles as Bonfire posts.

Mirrors `Bonfire.Ghost.Workers.MemberWebhookWorker`: the HTTP controller
verifies the signature and enqueues a job per webhook so the response stays
fast and transient errors get Oban's retries.

Auto-import is **opt-in** — gated on the instance setting
`[:bonfire_ghost, :auto_import_articles]`. When off, jobs are cancelled.

Args shape:

    %{
      "event" => "post.published" | "post.published.edited" | "post.edited"
               | "post.unpublished" | "post.deleted",
      "post" => %{...}   # the Ghost article object (post.current / post.previous)
    }

`post.published`/`post.published.edited`/published `post.edited` upsert the post; `post.unpublished`/
`post.deleted` **hide** it instance-wide (never delete) so any attached thread
is preserved — see `Bonfire.Ghost.EmbedHelper`.

# `auto_import_enabled?`

Whether Ghost article auto-import is enabled for this instance (opt-in).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
