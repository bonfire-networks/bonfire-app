# `Bonfire.Ghost.Workers.MemberWebhookWorker`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/workers/member_webhook_worker.ex#L1)

Oban worker that processes Ghost `member.*` webhooks asynchronously.

The HTTP controller enqueues a job per webhook so the response stays fast
(Ghost retries slow endpoints) and so transient DB errors get Oban's retry
machinery for free. Signature verification happens *before* enqueue — by
the time a job runs, the payload is trusted.

Args shape:

    %{
      "event" => "member.added" | "member.edited" | "member.deleted",
      "member" => %{...},   # Ghost member payload (previous, current)
      "previous" => %{...}  # optional, present on member.edited
    }

---

*Consult [api-reference.md](api-reference.md) for complete listing*
