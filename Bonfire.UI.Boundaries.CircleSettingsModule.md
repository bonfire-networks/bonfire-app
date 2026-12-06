# `Bonfire.UI.Boundaries.CircleSettingsModule`
[🔗](https://github.com/bonfire-networks/bonfire_ui_boundaries/blob/main/lib/circle_settings_module.ex#L1)

Lets an extension add a section to the settings of a circle (the "Manage" view of a circle, `Bonfire.UI.Boundaries.CirclesManagerLive`), such as "Offer paid membership".

To add one, a stateful component declares `@behaviour Bonfire.UI.Boundaries.CircleSettingsModule` and defines `circle_settings_component/0`. The component gets the circle as its `circle` prop, and decides for itself whether it applies to that circle and to the viewer (and renders nothing when it does not). A component of an extension that is not installed, or is disabled, is not shown.

Example:
```
@behaviour Bonfire.UI.Boundaries.CircleSettingsModule
def circle_settings_component, do: __MODULE__
```

# `circle_settings_component`

```elixir
@callback circle_settings_component() :: module()
```

Declares the stateful component to show in the settings of a circle.

# `components`

```elixir
@spec components() :: [module()]
```

The components that the installed and enabled extensions add to the settings of a circle.

# `modules`

```elixir
@spec modules() :: [atom()]
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
