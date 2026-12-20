# `Bonfire.Federate.ActivityPub.DataMigrations.HalfFilledPlaceholders`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/data_migrations/half_filled_placeholders.ex#L1)

Makes placeholders that were readied to be filled, and whose post was then never created, placeholders again. Before the fill was undone on a raise (`Bonfire.Federate.ActivityPub.Incoming`), a creation that raised left the placeholder's pointer undeleted, with no row and no place in its thread. On bonfire.cafe (9 of them in December) every like and reply to such a post was then refused.

Selects pointers of the generic `APActivity` type that aren't deleted, have a `Peered` URL, and have no `APActivity` row. A placeholder is the only thing made that way (`Bonfire.Federate.ActivityPub.AdapterUtils.get_or_create_placeholder/2`). Each is soft-deleted and put back in a thread of its own (`Bonfire.Federate.ActivityPub.Incoming.restore_placeholder/1`), so the next delivery of its post fills it. A post that never comes again stays a placeholder: nothing lists it, and the replies that wait under it stay there.

Safe to re-run: a restored placeholder is deleted, so it isn't selected again.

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
