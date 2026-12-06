# `Bonfire.Classify.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/web/classify_live_handler.ex#L1)

# `declared_extension`

# `handle_event`

Handles interactive selection of a single boundary dimension, updating the socket assign and clearing any other field's selection it no longer allows (`clear_unavailable_dimensions/1`). Used by both the new-group wizard and the group settings page via `BoundaryDimensionLive`.

# `handle_params`

# `init_group_boundary_assigns`

Initialises boundary dimension assigns with sensible defaults. Call from update/2 in components that render BoundaryDimensionLive.

# `maybe_switch_category`

Reloads the page's category when a live patch moves between a group and one of its topics (`GroupLive` serves both routes, so the topic chips patch rather than navigate). A no-op when the params name the category already loaded, as on the `handle_params` that follows mount.

# `mounted`

Loads the page's group or topic. With `redirect_topics_into_group: true` (`Bonfire.UI.Topics.CategoryLive`), a topic in a group redirects to its in-group URL right after the fetch, before the rest of the page is loaded.

# `new`

# `set_image`

# `sigil_p`
*macro* 

# `update_many`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
