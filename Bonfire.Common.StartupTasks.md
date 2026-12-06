# `Bonfire.Common.StartupTasks`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/startup_tasks.ex#L1)

Single supervised entry-point for one-shot startup tasks (`Bonfire.Common.StartupTask`) that must run AFTER instance Settings are loaded into Config by `Bonfire.Common.Settings.LoadInstanceConfig`, e.g.
recording ID cutoffs (`Bonfire.Common.Settings.IdCutoffs`), and one-off data rollouts.

Added to the supervision tree ONCE (right after `LoadInstanceConfig`) so new tasks need no further wiring, a task registers itself under a named key in the `:run` keyword list (keyword lists deep-merge across `config` declarations, so any extension adds its own without clobbering others'; set a key to `false` to unregister):

    config :bonfire_common, Bonfire.Common.StartupTasks, run: [id_cutoffs: Bonfire.Common.Settings.IdCutoffs]

Runs each registered task in `handle_continue`, i.e. AFTER `init/1` returns, so it NEVER blocks the rest of boot: sequentially, each guarded so one failing (or slow) task can neither break boot nor stop the others. A heavy task (e.g. a multi-million-row backfill) therefore runs in the background here while the app is already serving; it must be idempotent + self-gated (see `StartupTask`).

Uses `restart: :transient` plus a clean `:stop` means it isn't restarted once its tasks have run.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `run_all`

Runs every registered startup task (see `tasks/0`), each guarded. Runs in every env, each task decides for itself whether it should do anything in the current env.

# `start_link`

```elixir
@spec start_link(ignored :: term()) :: GenServer.on_start()
```

# `tasks`

The registered startup-task modules (the truthy values of the `:run` keyword list).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
