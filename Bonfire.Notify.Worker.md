# `Bonfire.Notify.Worker`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/workers/notify_worker.ex#L1)

Turns "this activity reached someone's notifications feed" into durable deliveries.

Two ops, shaped like `ActivityPub.Federator.Workers.PublisherWorker`'s `publish` and `publish_one`:

  * `fan_out` — works out who is still worth notifying and on what, assembles what the notification says once per language they read, and inserts one `deliver` job per device. Runs `Bonfire.Notify.FanOut.notify/3`, the same function a caller can run inline, so using the queue changes when the work happens and nothing about what it does.
  * `deliver` — puts one finished payload on one target's wire and turns the answer into what this job should do next.

And `digest`, one account's email digest, queued by the fan-out for when it is due (`Bonfire.Notify.Digest.schedule/2`).

Enqueued either by `Bonfire.Social.FeedActivities.maybe_enqueue_notify/2` inside the same transaction as the FeedPublish rows, so a publish that rolls back takes its notifications with it, or by a caller that ran the fan-out inline and only needs the deliveries queued.

# `digest_since`

When the notification that queued a waiting digest arrived, from the job's args, or nil.

# `enqueue_digest`

Queues an account's email digest for `at`, covering from `since` (when the notification that queued it arrived), unless one is already waiting or running for it, so every notification before then adds nothing and the first one's `since` is kept.

# `enqueue_fan_out`

Enqueues the fan-out for an activity that reached someone's notifications.

Called from `Bonfire.Social.FeedActivities.maybe_enqueue_notify/2` inside the publish's own transaction, so the job cannot outlive a rollback. Failing to queue must NOT fail the publish: the feed rows are the record and the notification is a consequence of them, so a missing Oban instance costs a notification rather than a post.

Inserts through `TestInstanceRepo.oban_insert/1` rather than `Oban.insert/1`, which picks the Oban instance belonging to the current repo context: in federation tests two instances run side by side and the bare call would enqueue into the wrong one.

# `queue_configured?`

Whether the `notify` queue is configured on this instance.

This extension declares it (`Bonfire.Notify.RuntimeConfig`), but a flavour can replace the queue list wholesale, and then jobs would be inserted and never run, hence this check at boot.

# `waiting_digests`

The digest jobs waiting for this account, for cancelling them when its schedule changes.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
