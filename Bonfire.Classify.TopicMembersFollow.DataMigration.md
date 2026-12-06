# `Bonfire.Classify.TopicMembersFollow.DataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/topic_members_follow_data_migration.ex#L1)

Lets members follow the topics of a members-only group that were made before topics got the grant (reported on prod as "Could not follow"). A members-only group's visibility grants nothing, so `:follow` on a topic in it only comes from its members circle, whose role carries none: such a topic could be read and posted in by its members but not followed, even by its moderators.

Each topic with a parent gets what `Bonfire.Classify.Boundaries.grant_parent_members_follow/2` gives it, which is nothing unless the parent's visibility carries no `:follow`.

Safe to re-run: the grant is an upsert.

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
