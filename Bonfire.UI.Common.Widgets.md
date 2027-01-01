# `Bonfire.UI.Common.Widgets`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/widgets/widgets.ex#L1)

Every widget places can offer: the ones extensions declare (`declare_widget`, see `Bonfire.UI.Common.WidgetModule`), and the custom ones admins write in instance settings.

A custom widget is stored at instance scope under `[Bonfire.UI.Common.Widgets, :custom, slug]` as `%{title:, text:, width:}`, and offered as `custom_<slug>`, rendered as markdown by `Bonfire.UI.Common.WidgetTextLive`. One without text isn't offered. The slug is generated, so renaming a widget keeps its place and its embeds.

# `areas`

The areas of a page: the keys its flavour lists widgets under (`[:main]` when it lists none), eg. `[:main, :sidebar]`.

# `bust_embed`

Purges every saved copy of a widget's embed: the ones on disk right away, and any proxy or CDN's in the background (see `Bonfire.Common.Cache.HTTPPurge`).

# `by_ids`

The declared widgets with these `ids`, in that order, as `Bonfire.UI.Common.WidgetsLive` renders them, for guests: one that isn't declared, is disabled or needs a signed-in user is left out.

# `custom`

The custom widgets admins wrote, leaving out any without text. Instance settings are mirrored into config, so they're read from there.

# `custom_id`

A custom widget's id: a string, unless an atom of that name exists (as for the ids of widgets a flavour lists).

# `custom_name`

What a custom widget is called in lists: its title, else the start of its text.

    iex> Bonfire.UI.Common.Widgets.custom_name("Start here", "Read **the guide**")
    "Start here"

    iex> Bonfire.UI.Common.Widgets.custom_name(nil, "Read **the guide**\n\nThen say hello")
    "Read the guide"

# `declared`

The widgets extensions declare.

# `delete_custom`

Deletes a custom widget, so every place and embed loses it.

# `embed_snippet`

The `widget_embed.js` tag that shows widget `id` on another site; `opts` become `data-*` attributes, empty ones left out.

    iex> Bonfire.UI.Common.Widgets.embed_snippet(:instance_pinned, theme: "dark", width: "", base_url: "https://x.social")
    ~s(<script src="https://x.social/js/widget_embed.js" data-widget="instance_pinned" data-theme="dark" async></script>)

# `embed_tag`

The cache tag of a widget's embed, which is also the path its copies are saved under, one per query string.

    iex> Bonfire.UI.Common.Widgets.embed_tag(:instance_pinned)
    "embed/widget/instance_pinned"

# `embeddable`

The widget `id` (an atom or string) as `Bonfire.UI.Common.WidgetsLive` renders it, for embedding on other sites: only one declared `embeddable` that guests can see, else nil.

# `for_place`

The widgets a place shows, in order, as the `%{module, data, type}` maps `Bonfire.UI.Common.WidgetsLive` renders (with their `id`).

A place is `{PlaceModule, key}`, eg. `{Bonfire.Web.Views.DashboardLive, :main}`. See `offered/2`.

# `new_custom_slug`

A slug for a new custom widget. Never made an atom: it would be a string again after a restart, and `Settings.delete/2` needs the key as stored.

# `offered`

Every widget a place can have, in order, each with whether it's `included`:

- the flavour's defaults come first, in their order (`config <app>, PlaceModule, widgets: [key: [id or {id, props}]]`), then every other widget that fits
- a page's areas are the keys its flavour config lists (`:main` when it lists none), and a widget sits in exactly one of them: the saved `[PlaceModule, :area, id]`, else the area whose flavour list names it, else the first area its `width` allows (`:wide` is the main area only, `:narrow` a sidebar only, `:any` either)
- a widget fits when its extension is enabled, it's not `current_user_required` with no viewer, and it has an area on the page; it's offered in that area only
- it's included when `[PlaceModule, :include, id]` says so, defaulting to whether the flavour lists it in any area of the page, so the instance's choice beats the flavour's and a person's beats the instance's (guests get the instance's)
- a saved order (`[:ui, :widget_order, order_key(place)]`) beats the default order

With `scope: :instance`, includes and order are the instance's own values (for its settings), whoever is viewing. The viewer still decides what fits: pass `nil` to list what guests can see.

# `offered_on_page`

Every widget a page can have, across its areas, for the viewer. See `offered/3`.

# `order_key`

The key a place's saved order is under, eg. `:dashboard_main_widgets` for `{DashboardLive, :main}`.

# `place_assigns`

A page's widget assigns (main area and sidebar, eg. the dashboard), at mount and after each edit mode change: `main_widgets`, `sidebar_widgets`, `editable_widgets` (the page, for a signed-in viewer), `widgets_addable` (by area) and `widgets_removed` (for Undo).

With `scope: :instance`, the instance's defaults, for its settings (see `offered/3`). With `for_guests: true`, the widgets guests can see, for a guest page's settings (eg. the homepage): `user` still edits them.

# `registry`

Every widget, declared and custom, as `declared_widget/0` maps.

# `save_custom`

Saves a custom widget's `%{title:, text:, width:}` at instance scope: a new one when `slug` is nil. `opts` are `Settings.put/3`'s, which refuses anyone but an admin.

# `save_order`

Saves a place's order, hidden widgets included so they keep their place.

# `sort_dropped`

Widgets in the order a drop left them: `order` is the `Draggable` hook's `target_order`, matched by `key_fun`.

The page doesn't know about hidden widgets, so `order` doesn't name them: each stays right after the widget it followed (or first, if it followed none), so that showing it again puts it back there.

    iex> Bonfire.UI.Common.Widgets.sort_dropped(["a", "hidden", "b", "c"], ["a", "c", "b"], & &1)
    ["a", "hidden", "c", "b"]

    iex> Bonfire.UI.Common.Widgets.sort_dropped(["hidden", "a", "b"], ["b", "a"], & &1)
    ["hidden", "b", "a"]

---

*Consult [api-reference.md](api-reference.md) for complete listing*
