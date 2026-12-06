# `Bonfire.Federate.ActivityPub.DataMigrations.OwnActorRemoteCopies`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/data_migrations/own_actor_remote_copies.ex#L1)

Removes copies of our own actors stored as remote objects before 18 November: an actor of ours listed in full in a document from elsewhere (eg. a collection of moderators or subgroups) was stored as someone else's, with nothing of ours behind it, and its URL then found that copy rather than the actor. On bonfire.cafe, the `Bonfire_Networks` group's copy made every incoming `Join` to it fail ("no local group to act on"); `Federation_Bot` had one too.

Selects rows of an actor type, stored as remote, whose id is on our host: our actors have no row of their own (they are served from their character), so any such row is a copy. Deletes each and clears what was cached of it, so the URL leads to the actor again. Other rows under our host stored as remote (eg. remote actors' `Update`s under ids minted here) are records of what others did, and are left alone.

Safe to re-run: once the copies are gone, nothing is selected.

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
