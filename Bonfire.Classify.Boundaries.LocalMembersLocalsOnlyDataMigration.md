# `Bonfire.Classify.Boundaries.LocalMembersLocalsOnlyDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/boundaries/local_members_locals_only_data_migration.ex#L1)

Makes the groups that only local people may join refuse requests from people on other instances.

`local:members` used to be `[:locals_may_join, :everyone_may_request]`, so a person elsewhere, who cannot join, could still ask to. It is now `[:locals_may_join]`, and the groups made before keep the old grant until it is taken off here, since `Controlled` rows are upserted and never pruned.

A group is recognised by holding `locals_may_join` and `everyone_may_request` and not `everyone_may_join`, which is the old `local:members` signature exactly: `open` holds `everyone_may_join`, `on_request` holds no `locals_may_join`, and no group visibility or participation slug grants `everyone_may_request`, so on a group the ACL can only come from the membership. Only groups are visited: on a post or an event the same ACL is also granted by the public visibility (to ask to quote), where it cannot be told apart from the membership's.

The recognition is done in the query, so only the groups to change are loaded. Safe to re-run: once the grant is off, a group no longer matches.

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
