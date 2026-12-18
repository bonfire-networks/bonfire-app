# `Bonfire.Boundaries.Scaffold.RemoteBlocksDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/scaffold/remote_blocks_data_migration.ex#L1)

Makes the blocks that remote actors sent before their blocks denied anything take effect.

A remote actor is scaffolded with a `ghost_them` circle but no ACL reading it (`:remote_user_boundaries`), so an incoming `Block` put one of our users in that circle and stopped nothing: they could still see and reply to the blocker's posts here. The ACL is now created the first time a remote actor blocks someone (`Bonfire.Boundaries.Blocks`), and this does the same for those who blocked someone already: it creates their ghost ACL and attaches it to their posts here, through `Bonfire.Boundaries.Scaffold.create_missing_boundaries_by_stereotype/3`.

Safe to re-run: someone put right has the ACL, so `base_query/0` no longer picks them up.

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
