# `Bonfire.Common.Settings.LoadInstanceConfig`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/load_instance_settings_into_config.ex#L1)

Loads instance Settings (see `Bonfire.Common.Settings`) from DB into OTP config / application env (see `Bonfire.Common.Config`)

While this module is a GenServer, it is only responsible for querying the settings, putting them in Config, and then exits with :ignore having done so.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `drop_empty_maps`

Removes empty maps, at any depth, from stored settings: an empty map is a module or group with nothing saved, and put into Config it would replace that key's whole config, defaults included. Other empty values (`""`, `[]`) are kept, as someone may have saved them.

    iex> drop_empty_maps(%{bonfire_common: %{Some.Module => %{}, other: %{a: ""}}})
    %{bonfire_common: %{other: %{a: ""}}}

    iex> drop_empty_maps(%{app: %{list: []}})
    %{app: %{list: []}}

    iex> drop_empty_maps([bonfire_common: %{Some.Module => %{}}, other_app: [key: 1]])
    [other_app: [key: 1]]

# `load_config`

# `start_link`

```elixir
@spec start_link(ignored :: term()) :: GenServer.on_start()
```

Populates the global cache with table data via introspection.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
