# `Bonfire.Social.BulkDeleteWorker`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/bulk_delete_worker.ex#L1)

Runs a bulk delete queued by `Bonfire.Social.BulkDelete.enqueue/4`, on the `deletion` queue.

Args: `"scope"`, `"user_id"`, `"filters"` and `"federate"`. The job selects with `Bonfire.Social.BulkDelete.page/4`, oldest first, and deletes each activity with `Bonfire.Social.BulkDelete.delete_activity/3` as the user. A failure is logged with the activity's id, and the run carries on. At the end it tells the user how many were deleted and how many failed.

Deletions are local: nothing is sent to other instances from this job. For the `"remote"` scope (an admin pruning other instances' posts) nothing is ever queued for delivery, whatever `"federate"` says. With `"federate"` on, each delete queues its own delivery on the federation queue, so this job stays short. With it off, no delivery is queued.

Limitations: the job is tried once, as running it again would only count the leftovers; filters that are no longer valid cancel it; a job that is cancelled or stops half-way leaves what it deleted deleted. The user is told through a live notification, so one who is not connected is not told.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
