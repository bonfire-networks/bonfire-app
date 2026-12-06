# `Bonfire.Classify.Boundaries.ModeratorsAreMembersDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/boundaries/moderators_are_members_data_migration.ex#L1)

Makes every existing moderator of a group a member of it.

A members-private group's posts are addressed to its members circle, and moderators sit in a circle of their own, so a moderator who was never a member could moderate the group yet not read a post in it, their own replies included. `Categories.add_moderator/4` now makes someone a member as well; this does the same for those made moderator before it did.

Membership only: nobody is made to follow the group, nor is it pinned to their sidebar.

Safe to re-run: a moderator who is already a member is skipped.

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
