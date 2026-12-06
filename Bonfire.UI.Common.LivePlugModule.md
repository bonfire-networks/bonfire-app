# `Bonfire.UI.Common.LivePlugModule`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/extension_behaviours/live_plug_module.ex#L2)

Add modules to the app's web routes.

usage: include this in your module: `@behaviour Bonfire.UI.Common.RoutesModule` and define a `__using__/1` macro with your routes in a `quote` block.

# `mount`

```elixir
@callback mount(params :: map(), session :: map(), socket :: map()) :: any()
```

# `on_mount`

```elixir
@callback on_mount(name :: any(), params :: map(), session :: map(), socket :: map()) ::
  any()
```

# `pipeline_name`
*optional* 

```elixir
@callback pipeline_name() :: atom()
```

# `app_modules`

# `modules`

```elixir
@spec modules() :: [atom()]
```

# `pipeline_function_error`

# `pipeline_names`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
