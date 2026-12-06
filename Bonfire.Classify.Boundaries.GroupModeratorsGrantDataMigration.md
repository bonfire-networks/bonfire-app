# `Bonfire.Classify.Boundaries.GroupModeratorsGrantDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/boundaries/group_moderators_grant_data_migration.ex#L1)

Gives the moderators circle of every group its `:moderate` role on the group, so the people listed as a group's moderators can act as moderators of it, settings included.

`Bonfire.Boundaries.Scaffold.Groups.empower_moderators_circle/2` writes that role, and `Bonfire.Boundaries.Scaffold.Groups.DataMigration` ran it for older groups without checking it had worked: a group whose moderators circle was duplicated, or whose role row was lost, kept a list of moderators who held nothing on it.

A group with two moderators circles has them merged first (`Bonfire.Boundaries.Scaffold.DuplicateStereotypeCirclesDataMigration`, which the migration runs just before this one), as `empower_moderators_circle/2` refuses a group with two. A group that still fails is logged and left as it was, so one group can't stop the others.

Safe to re-run: granting a role the circle already holds changes nothing.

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
