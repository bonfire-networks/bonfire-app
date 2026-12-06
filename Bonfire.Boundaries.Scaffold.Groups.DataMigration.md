# `Bonfire.Boundaries.Scaffold.Groups.DataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/boundaries/scaffold_groups_data_migration.ex#L1)

Backfills the `group_members` stereotype circle for all existing groups (Categories with
`type: :group`) that were created before the scaffold was introduced.

Safe to re-run: groups that already have a members circle are excluded by the query,
so the batch shrinks to zero naturally.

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
