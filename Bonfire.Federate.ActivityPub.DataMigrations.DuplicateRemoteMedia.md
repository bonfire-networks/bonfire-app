# `Bonfire.Federate.ActivityPub.DataMigrations.DuplicateRemoteMedia`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/data_migrations/duplicate_remote_media_data_migration.ex#L1)

Removes the copies of a remote media that each `Update` of it made before 27 October: PeerTube sends one each time a video gets views, and with no AP row for it each made another (on bonfire.cafe, 436 to 652 copies of each of 7 videos, all in feeds).

Keeps the earliest copy of each (the lowest id) and deletes the others, with their feed activities and mixins (`Bonfire.Social.Objects.do_delete/2`), one at a time so a copy that fails costs only itself. The one kept is then what the AP id leads to: its `Peered` URL, which the next `Update` finds it by, and the AP row's `pointer_id` if there is one. Nothing is federated: the media is someone else's.

Selects copies by the AP id they hold (`metadata.json_ld.id`), whatever sent them. Safe to re-run: once one copy is left, nothing of it is selected.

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
