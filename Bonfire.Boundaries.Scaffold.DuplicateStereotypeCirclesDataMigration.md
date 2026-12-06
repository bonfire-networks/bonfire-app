# `Bonfire.Boundaries.Scaffold.DuplicateStereotypeCirclesDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/scaffold/duplicate_stereotype_circles_data_migration.ex#L1)

Merges the duplicate stereotype circles that concurrent jobs made.

`Circles.get_or_create_stereotype_circle/2` reads, finds none and creates, and nothing keeps the pair of caretaker and stereotype unique, so two jobs for the same new caretaker (a remote instance's `Peer`, a group) each made a circle. The caretaker then had two, and every later call returned `{:error, "Unexpected number of stereotypes"}`.

Keeps the earliest circle of each caretaker and stereotype, adds the members of the others to it, and deletes the others (their rows go with their pointer). Only circles: a user's custom ACLs share a caretaker and a stereotype too, and deleting one deletes its grants.

Safe to re-run: once merged, `base_query/0` picks up nothing.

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
