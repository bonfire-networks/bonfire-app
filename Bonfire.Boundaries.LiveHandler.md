# `Bonfire.Boundaries.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_boundaries/blob/main/lib/web/live_handlers/boundaries_live_handler.ex#L1)

# `acl_create`

# `handle_event`

# `maybe_check_boundaries`

# `maybe_redirect_to`

# `my_acls`

# `preload_boundaries`

Loads the boundary of every listed object the viewer is shown, in one query (`Boundaries.boundaries_on_objects/2`), into each one's `object_boundary`, so a card can tell whether its body may be shown, its action buttons can ask `can?/3` in memory rather than optimistically, and its menu needs no query to open. Leaves alone any that already has one.

Takes and returns `{assigns, socket}` pairs, as `maybe_check_boundaries/2` does.

# `prepare_assigns`

# `preview`

# `scope_origin`

# `sigil_p`
*macro* 

# `subject_icon`

# `subject_name`

# `unblock`

# `update_many`

# `update_many_opts`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
