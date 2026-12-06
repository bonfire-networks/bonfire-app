# `Bonfire.Common.ConfigModule`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/extension_behaviours/config_module.ex#L2)

A global cache of runtime config modules to be loaded at app startup.

# `config`

```elixir
@callback config() :: any()
```

Set runtime config

# `config_module`

```elixir
@callback config_module() :: any()
```

Declares a config module

# `modules`

```elixir
@spec modules() :: [atom()]
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
