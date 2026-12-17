# `Bonfire.Boundaries.Circles.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_boundaries/blob/main/lib/web/live_handlers/circles_live_handler.ex#L1)

# `add_member`

# `allowlist_opts`

The `Bonfire.Boundaries.Allowlist` options for the allowlist page the socket is on.

# `block_scope`

The scope to block or unblock in: the instance's list, as the signed-in user who acts, or their own. Never a scope taken from the page.

# `check_may_block_in_scope`

Changing an instance-wide block list takes `:block` on the instance, whatever the page shows. Any other scope is the person's own.

# `circle_create`

# `drop_member`

Takes someone who was removed out of a circle members list. The circle page's `inline` list keeps their row, to offer Undo in it, until the next removal.

# `handle_event`

# `handle_params`

# `load_manager`

Loads the circles manager, optionally opening a specific editable circle.

# `maybe_redirect_to`

# `members_changed`

After a members list loaded, gained or lost someone. On the circle page's `inline` list, loads how the viewer and the new members follow each other (three queries for all of them), and tells the page its count and whether Follow all has anyone left to follow. On the silenced or the ghosted list, loads which members are in both, so are blocked (one query for all of them). Any other list is returned as is.

# `my_circles_paginated`

# `newest_members_first`

Members in the order `Circles.list_members/2` gives them, newest first. Someone just added has no entry id yet, so comes before the rest.

# `put_member`

Shows `subject` in a circle members list (`CircleMembersLive`) that has just gained them, without reloading the list.

# `remove_from_circle_tuples`

# `set_circles_tuples`

# `show_manager_create`

Shows the circle creation form from any manager entry point.

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
