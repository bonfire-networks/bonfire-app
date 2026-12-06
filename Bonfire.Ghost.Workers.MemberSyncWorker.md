# `Bonfire.Ghost.Workers.MemberSyncWorker`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/workers/member_sync_worker.ex#L1)

Oban worker for one-off Ghost member backfills.

Webhooks and passwordless sign-in keep future member changes in sync, but after syncing or creating `ghost_tier:*` circles we need a background pass over existing Ghost members so their Bonfire accounts/users are inserted into the right circles.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
