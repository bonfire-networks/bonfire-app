# `Bonfire.Social.Feeds.Addressing.Backfill`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/feeds/feed_addressing_backfill.ex#L1)

One-off backfill for the local/remote feed refactor: RECLASSIFIES legacy origin-feed rows into the new
`(origin × boundary)` buckets so the `feed_id IN [buckets]` read returns all history. SET-BASED, one legacy
feed at a time — no per-row batching (each statement is a `feed_id = X` scan on the existing `(feed_id)` index),
so it avoids the index bloat a delete-per-batch cursor accumulates. Standalone module in `lib/` (NOT in
`priv/repo/migrations/`, so it never auto-runs); invoke by hand in `bin/bonfire remote`:

    Bonfire.Social.Feeds.Addressing.Backfill.run()          # both feeds, local then remote
    # or one at a time:
    Bonfire.Social.Feeds.Addressing.Backfill.reclassify_local()
    Bonfire.Social.Feeds.Addressing.Backfill.reclassify_remote()

Classification uses the guest-sibling signal (no ACL/`Controlled` join): legacy `"public"`/`"public_remote"`
writes produced BOTH a `:guest` (`0AND0M…`) row and a `3SERS…`/`7EDER…` row, so **a sibling guest row ⇔ public**.
Legacy `local` (`3SERS…`, = `local_custom`) → `local_public` if it has a guest sibling, else `local_instance_only`;
legacy `activity_pub` (`7EDER…`, = `remote_custom`) → `remote_public` if it has a guest sibling, else **LEFT in place**
(a no-guest `7EDER…` row is an addressed `remote_custom` row — non-public remote content; legacy never wrote a
`7EDER…` row for non-public remote, see `feed_activities.ex:533` — so moving it would misclassify it). Idempotent:
`ON CONFLICT DO NOTHING` on the inserts + the delete keys on "row now has a bucket row", so re-runs converge.

⚠️ **Run with the `feed_addressing` WRITE flag OFF.** `local_custom`/`remote_custom` REUSE the legacy `3SERS…`/`7EDER…`
ids, so if addressing is on while this runs the addressed path is concurrently writing `*_custom` rows into those same
feeds. Remote self-corrects (no-guest ⇒ left in place). LOCAL does NOT: a no-guest `3SERS…` row is ambiguous — legacy
`"local"`-boundary (→ `local_instance_only`) vs addressed `local_custom` (→ must stay), and the guest signal can't tell
them apart. With write OFF the feeds hold only legacy rows (no addressed `*_custom`), so every no-guest `3SERS…` is
unambiguously instance-only. Flip write-on AFTER this completes; addressed `*_custom` rows then land in the emptied
feeds untouched.

It also drops each now-redundant legacy `:guest` (`0AND0M…`) row whose activity moved into a PUBLIC bucket
(`local_public`/`remote_public`) — the content lives there now. Requires the guest-feed READERS (e.g. `:explore`) to
already read the public buckets, which the query switch does. (It does NOT synthesise rows for activities that never
had a legacy global row — old custom-boundary posts; that is `Bonfire.Social.Feeds.Addressing.Fill`.)

# `reclassify_local`

Legacy `local` (3SERS…): public (guest sibling) → local_public, else instance-only → local_instance_only.

# `reclassify_remote`

Legacy `activity_pub` (7EDER…): public_remote (guest sibling) → remote_public. No-guest rows are addressed
`remote_custom` (non-public remote) and are LEFT in place.

# `run`

Reclassify BOTH legacy feeds, one at a time (local then remote). Run with `feed_addressing` OFF.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
