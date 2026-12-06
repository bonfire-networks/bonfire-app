# `Bonfire.Classify.Boundaries.GroupAclSignaturesDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/boundaries/group_acl_signatures_data_migration.ex#L1)

Brings existing groups onto the current membership ACL signatures.

Several things changed under them. First, `:request` left the read bundles and `:join` left `verbs_partake`, so six ACLs were versioned: each kept its name and took a new id, while the old id lives on under a `*_follow_join_request` / `*_request` name marked `deprecated`. Nothing edited the old rows, because preset ACLs are global fixtures that every object ever created against them still points at. Groups are re-pointed here; posts are deliberately left alone, where a legacy `:request` is wanted and a legacy `:join` is meaningless.

Second, the membership signatures grew `:everyone_may_join` and `:everyone_may_request`: `open` is `[:everyone_may_join, :everyone_may_request]` and `local:members` is `[:locals_may_join, :everyone_may_request]`. Matching is `MapSet.subset?`, so a group carrying only the old ACLs stops matching its own membership and falls back to `invite_only` (`Presets.membership_slug/1`). The missing grants are added here so each group keeps meaning what it always meant.

Third, `on_request` stopped applying `no_follow`. Reviewing who may JOIN a group is not a reason to stop anyone FOLLOWING it, and the two are answered by different dimensions now. Existing groups keep that denial until it is taken off here, since `Controlled` rows are upserted and never pruned.

Fourth, `open` stopped granting `everyone_may_see_read`, which listed every open group whatever its visibility said. Seeing a group is the visibility dimension's answer. It comes off the same way as `no_follow`.

Fifth, the participation ACLs `locals_may_contribute` and `remotes_may_contribute` stopped granting the rungs below contribute (see, read, interact), for the same reason: a group anyone may post in was visible and readable to anyone. They were versioned like the first six, and groups are re-pointed the same way.

Membership is re-derived from the OLD signatures, hardcoded below, because those are what the data was written against: asking the current config would answer `invite_only` for exactly the groups that need fixing.

Safe to re-run: a group already holding the live ACL is skipped, and re-pointing is a no-op once no deprecated id remains.

# `down`

```elixir
@spec down() :: :ok
```

# `retired`

The ACLs this backfill takes off a group without replacing them, keyed by membership slug. Exposed alongside `versioned/0` because a deprecated ACL is accounted for by appearing in either: one was replaced by a new id, the other is simply retired.

# `up`

```elixir
@spec up() :: :ok | no_return()
```

# `versioned`

The deprecated-to-live ACL mapping this backfill applies. Exposed so a test can assert no `deprecated` ACL is left unmapped, which would strand every object still pointing at it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
