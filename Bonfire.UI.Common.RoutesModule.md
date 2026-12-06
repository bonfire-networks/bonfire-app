# `Bonfire.UI.Common.RoutesModule`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/extension_behaviours/routes_module.ex#L2)

Add modules to the app's web routes.

usage: include this in your module: `@behaviour Bonfire.UI.Common.RoutesModule` and define a `__using__/1` macro with your routes in a `quote` block.

# `declare_routes`
*optional* 

```elixir
@callback declare_routes() :: any()
```

# `app_modules`

# `modules`

```elixir
@spec modules() :: [atom()]
```

# `use_modules`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
