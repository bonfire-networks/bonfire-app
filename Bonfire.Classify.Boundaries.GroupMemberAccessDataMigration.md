# `Bonfire.Classify.Boundaries.GroupMemberAccessDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/boundaries/group_member_access_data_migration.ex#L1)

Gives the members of every group the per-group role that lets them read it.

Members read a group through the members circle's role on the group itself, which only `Bonfire.Classify.Boundaries.init_boundaries/4` and `replace/4` wrote. `Bonfire.Boundaries.Scaffold.Groups.DataMigration` scaffolded older groups without it, so their members read through the global participation ACLs, which stopped granting read when the group dimensions stopped granting see. A group whose visibility is a preview then shows its own members the gate.

The visibility and participation are read back from each group's own ACLs, as `replace/4` is given them. Safe to re-run: `regrant_role/4` clears only the participation roles, so anything else an admin granted the circle survives.

# `down`

```elixir
@spec down() :: :ok
```

# `grant_member_access`

Grants the group's members circle its role on the group, from the visibility and participation the group's ACLs carry. No person acts in a backfill, which `:data_migration` says.

# `up`

```elixir
@spec up() :: :ok | no_return()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
