# `Bonfire.Social.Objects.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_social/blob/main/lib/live_handlers/objects_live_handler.ex#L1)

# `assign_thread_bell`

# `conversation?`

Whether this object is a direct message, whose page reads as a private conversation rather than a public thread.

# `default_preloads`

# `handle_event`

# `load_object_assigns`

# `load_object_assigns`

# `maybe_assign_invitation`

For a page opened with an invite link (`?link=`) to the object it loaded, eg. an event: assigns the `invitation` to show above it, or nil.

# `maybe_redirect_to`

# `not_found_fallback`

# `reply_in_thread`

Where to send a page that loaded a reply as if it started a thread: its place in the thread (`Bonfire.Social.Threads.permalink/2`), or nil for the start of a thread, anything not in one, or a page already showing a reply within its thread (`reply_id`).

Without it, a reply's own page shows the reply as the start of a thread, and again below that.

# `sigil_p`
*macro* 

# `thread_bell?`

Whether a thread started by or containing this object offers a bell for its replies. Not a direct message's: its replies reach everyone in it by being addressed to them, which a bell doesn't change.

TODO: a bell in a direct message could quiet the thread, or follow only one branch of it, once its replies notify through bells and a bell turned off quiets the replies addressed to you there.

# `thread_bell_aside`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
