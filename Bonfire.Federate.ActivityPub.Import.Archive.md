# `Bonfire.Federate.ActivityPub.Import.Archive`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/import/archive.ex#L1)

An account archive zip as an import source (see `Bonfire.Common.ImportModule`): Bonfire's own export, or Mastodon's. One name table covers both, since their file names don't collide (`likes.csv` is Bonfire's, `likes.json` Mastodon's).

The zip is read with `Bonfire.Common.Import.Zip`, which checks every entry name before anything is read, and only the entries the import needs are ever extracted, into the staged dir. Materializing turns the picked items into import jobs: the lists for the extensions owning them, the outbox for `Bonfire.Federate.ActivityPub.Import.OutboxOps`.

# `materialize`

The picked items as import jobs: one per list, and the outbox's (see `OutboxOps.outbox_job/2`), lists first so a large outbox doesn't hold them up while queueing. The profile is filled in here rather than queued, from the actor document and the archive's own avatar and banner.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
