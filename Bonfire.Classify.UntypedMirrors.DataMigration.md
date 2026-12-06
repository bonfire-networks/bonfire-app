# `Bonfire.Classify.UntypedMirrors.DataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/untyped_mirrors_data_migration.ex#L1)

Puts right the mirrors of remote `Group`s made before 23 August, when `Categories.create_remote/2` set no type: an untyped category is shown as a topic, and those mirrors have whatever boundaries the code of the day gave them, some none at all (so people here can't open them).

Each one gets what a re-fetch of its actor would give it now (`Categories.update_remote_actor/2`): the group scaffold, the boundaries its declarations ask for, and the type they say (a group or a topic), from the actor we already hold rather than a fetch.

Safe to re-run: a mirror that has a type is no longer selected.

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
