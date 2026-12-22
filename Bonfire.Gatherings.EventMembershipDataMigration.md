# `Bonfire.Gatherings.EventMembershipDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/migrations/event_membership_data_migration.ex#L1)

Gives the events made here before attendance had its own option the `open` membership, so people may still answer them: answering needs the `:join` verb, which only a membership grants.

An event is taken to be one of those when it was made by someone on this instance and nothing grants anyone `:join` on it. Events hosted elsewhere are left alone (their host's `joinMode` decided their membership when they arrived), and so are those that already have a membership which grants `:join` (`open` or `local:members`). An event that was set to ask to attend or to invite only after attendance came in has no `:join` grant either, and cannot be told from one made before (`on_request` adds only `everyone_may_request`, which a public or local event has anyway), so it is opened too: run it before those options reach anyone.

Safe to re-run: an event it has opened no longer matches.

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
