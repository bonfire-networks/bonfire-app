# `Bonfire.Classify.Boundaries.LocalCommunityVisibilityDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/boundaries/local_community_visibility_data_migration.ex#L1)

Makes the groups made from the `local_community` preset readable on this instance.

The preset used to pair the preview visibility (`nonfederated:preview`) with `local:members` and `local:contributors`, so outsiders only saw the gate. It now uses `nonfederated`, and the groups made from it earlier keep the old visibility until they are moved here. Only a group whose three dimensions are exactly the preset's moves: one that merely shares some of them was set up on purpose.

The visibility ACLs are added before the old ones come off, so a group is never momentarily left without a visibility. Safe to re-run: once a group reads `nonfederated` it no longer matches.

# `down`

```elixir
@spec down() :: :ok
```

# `up`

```elixir
@spec up() :: :ok | no_return()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
