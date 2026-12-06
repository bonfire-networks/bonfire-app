# `Bonfire.Common.Config.LoadExtensionsConfig`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/load_extensions_config.ex#L1)

Loads instance Settings from DB into Elixir's Config

While this module is a GenServer, it is only responsible for querying the settings, putting them in Config, and then exits with :ignore having done so.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `load_configs`

# `start_link`

```elixir
@spec start_link(ignored :: term()) :: GenServer.on_start()
```

Populates the global cache with table data via introspection.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
