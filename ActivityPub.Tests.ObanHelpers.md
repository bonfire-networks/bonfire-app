# `ActivityPub.Tests.ObanHelpers`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/testing/oban_helpers.ex#L4)

Oban test helpers.

# `drain`

Keep running queued jobs until the queue stays empty, rather than only the jobs queued right now.

`perform_all/0` works from a single snapshot, so anything a job enqueues while running is left sitting in the queue: deleting a user, for example, enqueues the outgoing `Delete` activity from inside the deletion job, so one `perform_all/0` deletes locally and federates nothing.

Bounded, so a job that re-enqueues itself fails the test rather than hanging it.

# `list_queue`

# `member?`

# `perform`

# `perform_all`

# `wipe_all`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
