# `Bonfire.UI.Common.LivePlugs.LayoutWidgets`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/live_plugs/layout_widgets.ex#L1)

Assigns `layout_widgets`: the widgets a flavour shows on every page, in the right sidebar, by listing them with `config :bonfire_ui_common, Bonfire.UI.Common.LayoutLive, widgets: [sidebar: [id]]`. An admin can turn one off with `[Bonfire.UI.Common.LayoutLive, :include, id]`.

Everyone gets what guests can see, at instance scope. The result is kept for a minute (`config :bonfire_ui_common, Bonfire.UI.Common.LivePlugs.LayoutWidgets, cache_ttl: ms`, 0 to not keep it), so an admin's change can take that long to show.

# `mount`

# `on_mount`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
