# `Bonfire.UI.Common.FeedFilterControlModule`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/extension_behaviours/feed_filter_control_module.ex#L1)

Controls that extensions add to the feed filters editor, one row each, for a filter they own (the query half of that filter is a `Bonfire.Common.FeedFilterModule`, and the field is declared in the extension's config).

A control is a stateless component, declared with `declare_feed_filter_control/2`:

    declare_feed_filter_control(:nearby, filters: [nearby: nil], after: :happening)

- the name is the section key, which a host lists in its `sections` to show the control
- `filters` lists the filter keys the control owns, each with the value that means "off", so the editor's Reset and Apply know them
- `after` is an optional anchor: the built-in row to show it after (`:happening` is the only one supported), else it comes last

The control's events carry the owning extension's name as a prefix (eg. `Bonfire.Geolocate:set_location`), so they reach that extension's `LiveHandler`.

# `declared_feed_filter_control`

```elixir
@callback declared_feed_filter_control() :: map()
```

Declares a feed filter control: a map with `name`, `module`, `app`, `type`, `filters` and optionally `after`

# `app_modules`

# `controls`

The controls declared by the given modules (all of those found by default), in the given order

# `declared`

What a module declared as a control, or nil if it declares none

# `modules`

```elixir
@spec modules() :: [atom()]
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
