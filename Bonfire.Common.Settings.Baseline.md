# `Bonfire.Common.Settings.Baseline`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/baseline.ex#L1)

What the layers below the instance's stored settings hold, for every key those settings overwrite: the config files, then the environment (`config/runtime.exs`, which fills the app config at boot), then the instance's stored settings, each overwriting the one below in the app config.

The stored settings are written over the app config (at boot, `Bonfire.Common.Settings.LoadInstanceConfig`, and on every instance write, `Bonfire.Common.Settings`), so what was there is gone from it. This keeps what was, per key, taken just before the first overwrite: `snapshot/1`. Removing the instance's setting then puts it back (`restore/2`), with no restart, and a key that nothing set below is deleted as before. `overridden?/2` says whether a key holds an instance value now, which is how a secret read tells the instance's ciphertext from the plain value of the layer below.

It is kept in the application environment of `:bonfire_settings_baseline`: one key for each app, holding a tree of maps by the keys of the settings, with an entry (`{:value, v}`, or `:none`) as each leaf. There is an entry for each overwritten key that a lower layer held a value for, and for each key that opts in with `track_overrides: true` or is a secret (`Bonfire.Common.ConfigSettingsRegistry.tracked?/1`), whether or not a lower layer held one. Any other key that nothing set below has no entry, and is just deleted when removed. A key holds an entry or a level of keys, not both: a key is not recorded when an entry is already at it or above it, or below it.

So a lookup is one ETS read, and copies that app's recorded tree (small: only the keys the instance overwrote). Lookups happen only on a secret's read and on an admin's removal, and a write or a removal (the admin's, rarely) never touches a term that every process may hold.

# `get`

```elixir
@spec get(atom(), [term()]) :: {:ok, term()} | :none | :error
```

What the layers below held for the key: `{:ok, value}`, or `:none` when nothing, or `:error` when it is not overridden.

# `overridden?`

```elixir
@spec overridden?(atom(), [term()]) :: boolean()
```

Whether the key holds a value of the instance's stored settings (one was recorded and not restored since). Exact for a key that opts in with `track_overrides: true` at a read site and for a secret key, which are recorded even when no lower layer held a value. For any other key, only when a lower layer held a value.

# `restore`

```elixir
@spec restore(atom(), [term()]) :: :ok
```

After the instance's setting at `keys` (and every key below it) was removed from the app config: puts back what the layers below held, key by key, and forgets the record. A key that nothing set below stays deleted. Cost: one read of the app's recorded keys (a copy of that small subtree), one config write for each key put back, and one write to forget them.

# `snapshot`

```elixir
@spec snapshot(map() | keyword(), map() | keyword() | nil) :: :ok
```

Records the current app config value of every key in the settings tree (`%{otp_app => settings}` or `[otp_app: settings]`, as stored), for the keys not recorded yet. Call it just before the tree is put in the config. Cost: for each key of the tree, one read of the app's recorded tree (a copy of it), and one write for each key new to it.

`stored_before` is what the instance had stored before the write that is being put in the config (`nil` at boot, when the config still holds only the layers below): a key it already held was overwritten in the config by an earlier write, so what the config holds for it is not a lower layer, and it is not recorded now (a key of the lower layers was recorded then).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
