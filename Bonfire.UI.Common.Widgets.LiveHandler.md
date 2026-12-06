# `Bonfire.UI.Common.Widgets.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/widgets/widgets_live_handler.ex#L1)

Edit mode's events: a signed-in person changes a page's widgets on the page itself, for themselves only, or on a settings page (`assign_settings_page/4`), where an admin can set the instance's defaults.

The page is `socket.view`, or the settings page's `widgets_place`, never read from params. Saves use the same keys as `Bonfire.UI.Common.Widgets`.

# `assign_settings_page`

Sets up a settings page that edits another page's widgets, eg. the dashboard's from `/settings/user/dashboard`: assigns `widgets_place`, `widgets_scope` (`:instance` for the instance's defaults, else the viewer's own), `widgets_for_guests` and `widgets_editing`, the `Widgets.place_assigns/4` of that page as a map.

With `for_guests: true` it offers the widgets guests can see, for a guest page (eg. the homepage).

They live under their own keys so the settings page's layout keeps its own `sidebar_widgets`.

# `handle_event`

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
