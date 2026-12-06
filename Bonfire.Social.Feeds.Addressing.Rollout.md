# `Bonfire.Social.Feeds.Addressing.Rollout`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/feeds/feed_addressing_rollout.ex#L1)

One-shot per-instance rollout of write feed-addressing, run once per boot by
`Bonfire.Common.StartupTasks` (see that module for the boot-time contract).

When the `feed_addressing` WRITE flag is still off, it reclassifies the legacy origin feeds into the `(origin × boundary)` buckets (`Bonfire.Social.Feeds.Addressing.Backfill` + `.Fill`) and then flips the flag ON via instance Settings (durable in the DB + mirrored into live Config, and reloaded on subsequent boots). Gated on the flag itself: once on, this is a no-op on every later boot, so the multi-million-row reclassify never re-scans.

Non-boot-blocking by design: the READ path is already correct without the backfill (the `:addressed` bucket union subsumes the legacy `3SERS…`/`7EDER…` feeds), so this churns in the background while the app is already serving. It only enables (a) the #1586 preset partitioning and (b) write-addressing, neither urgent.

⚠️ Ordering: the backfill runs with the write flag OFF (this flips it ON only at the very end), so legacy `3SERS…` rows stay unambiguously classifiable, see the `Backfill` moduledoc.

# `backfill_and_enable`

The rollout itself: reclassify the legacy origin feeds into buckets, then flip write-addressing on.

Separate from `run/0` so tests can exercise it directly (`run/0` declines in the test env, per the "called directly" contract in `Bonfire.Common.StartupTask`). Callers other than `run/0` are responsible for checking `enabled?/0` first.

# `enabled?`

Whether write feed-addressing is already enabled for this instance.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
