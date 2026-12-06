# `Bonfire.UI.Groups.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_groups/blob/main/lib/live_handler.ex#L1)

# `handle_event`

# `handle_info`

A post was published in a group or topic the sidebar listens to (`Bonfire.Social.LivePush`'s `:new_activity`, broadcast on the outbox the group or topic boosts the post into, so its subject is that group or topic and its object the post). Only passes it on to the sidebar component, which holds the order and what it has already seen.

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
