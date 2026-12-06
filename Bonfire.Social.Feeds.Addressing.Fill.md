# `Bonfire.Social.Feeds.Addressing.Fill`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/feeds/feed_addressing_fill.ex#L1)

Companion to `Bonfire.Social.Feeds.Addressing.Backfill` (which reclassifies existing legacy rows). This one SYNTHESISES the rows that never existed: old custom-boundary posts by local users got only an outbox+thread row, never a global feed row, so under the addressed `:local` query (`feed_id IN [buckets]`) they would vanish, whereas the legacy OR showed them via its "no subject peer AND no object peer" arm. So for every local-authored activity that has NO local bucket row, add a `local_custom` row (idempotent).

Standalone `EctoSparkles.DataMigration` in `lib/` (never auto-runs). Run it alongside the reclassify pass, before flipping `FEED_ORIGIN_STRATEGY=:addressed`:

    EctoSparkles.DataMigration.Runner.run(Bonfire.Social.Feeds.Addressing.Fill)

`base_query` re-expresses the origin filter's local-author test (activities.ex): a local subject (character with no `peered.peer_id`) AND a local/absent object (no `peered.peer_id`), excluding the AP fetcher, that lack any of the local buckets. All such rows are custom by elimination (public/local posts already have and were reclassified from their `3SERS…` row), so they all get `local_custom`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
