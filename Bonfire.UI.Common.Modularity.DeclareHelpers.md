# `Bonfire.UI.Common.Modularity.DeclareHelpers`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/extension_behaviours/declare_helpers.ex#L1)

# `component_type`

# `declare_feed_filter_control`
*macro* 

Declares a stateless component as a control for a feed filter in the feed filters editor, see `Bonfire.UI.Common.FeedFilterControlModule`

# `declare_module_optional`
*macro* 

# `declare_nav_component`
*macro* 

# `declare_nav_link`
*macro* 

# `declare_settings`
*macro* 

# `declare_settings_component`
*macro* 

# `declare_settings_nav_component`
*macro* 

# `declare_settings_nav_link`
*macro* 

# `declare_widget`
*macro* 

Declares a widget, for places (eg. the dashboard or the guest home) and their settings to offer. Options:

- `id`: the stable atom settings and places key on (default: from the module name, eg. `WidgetInstanceInfoLive` gives `:instance_info`)
- `icon`, `description`: shown in settings
- `empty_note`: when it will show, eg. "Shows once there are events", for previews of a page where it's still empty (see `Bonfire.UI.Common.WidgetEmptyNoteLive`)
- `skeleton`: the shape edit mode sketches for it, one of `Bonfire.UI.Common.WidgetSkeletonLive.shapes/0` (default `:text`)
- `width`: `:wide` for the main area only, `:narrow` for a sidebar only, or `:any` for either (default, so leave it out)
- `current_user_required`: only for signed-in people (default false)
- `embeddable`: can be embedded on other sites (default: when guests can see it)
- `props`: passed to the component wherever it's placed

# `default_widget_id`

A widget's id (as text) when it doesn't declare one: its module's last part without `Widget` and `Live`, eg. `WidgetInstanceInfoLive` gives `"instance_info"`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
