# `Bonfire.Notify.DataMigrations.FoldNativeDevices`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/data_migrations/fold_native_devices.ex#L1)

Folds the rows of the old `bonfire_notify_native_push_device` table into `bonfire_notify_push_device`, giving each one the per-user subscription that web devices always had.

Written through the same functions a native client registers through, so the rows this produces are the rows registering produces. That also means it fixes what it copies: the old table let one device token belong to one `user_id`, so a second account registering the same phone took it from the first. Each old row becomes a device plus one subscription, and a device two accounts share ends up with two.

Each row is deleted once it has been folded, which is what lets the run resume where it stopped rather than starting over.

Lives here rather than in the migration so it can be tested.

# `base_query`

# `config`

# `migrate`

Folds `rows` in the repo given as `opts[:repo]` (a migration passes the one it runs on), else the normal one.

# `table`

The table this reads from, which no longer has a schema.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
