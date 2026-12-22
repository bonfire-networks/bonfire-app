# `Bonfire.Gatherings.RemoteEventMembershipDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/migrations/remote_event_membership_data_migration.ex#L1)

Gives events hosted elsewhere the membership their host's document says, where ingest left them without one, or as invite only but still holding the public's grant to `:request`. Either way our people could ask to attend an event that takes no requests, as the boundary alone decides that.

Only events that haven't ended (their end, else their start, is after now). Those with no stored ActivityPub `Event` document are left as they are, and counted in the log. Events hosted here are not touched.

An event nothing grants anyone `:join` on is a candidate (one that takes requests, or only invited people, included), and gets its document's membership again, so re-running changes nothing. An event with a `:join` grant is left alone, even if its host's document has changed since (an `Update` applies that).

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
