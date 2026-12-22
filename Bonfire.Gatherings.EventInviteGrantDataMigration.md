# `Bonfire.Gatherings.EventInviteGrantDataMigration`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/migrations/event_invite_grant_data_migration.ex#L1)

Lets those who can see an event invite to it (`Bonfire.Gatherings.WhoCanInvite.grant_viewers/1`), for the events made or received before that was set on their boundary, without which nobody but the organiser may invite.

Only events that haven't ended (their end, else their start, is after now, or they have no time), and are not invite only (which have their own level of who can invite). An event with no membership at all reads as invite only, so it is left too. Limitation: one with no end that started earlier today is left out, though it has not ended.

Safe to re-run: granting again changes nothing.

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
