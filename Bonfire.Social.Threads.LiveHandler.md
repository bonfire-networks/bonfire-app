# `Bonfire.Social.Threads.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_social/blob/main/lib/live_handlers/threads_live_handler.ex#L1)

# `component_id`

Deterministic DOM id for thread reply components. Shared by stream configs and `send_update` targets so PubSub updates reach branches at any depth.

# `handle_event`

# `handle_info`

# `handle_params`

# `insert_comments`

# `live_more`

# `live_more_stream`

# `load_thread`

Loads a thread synchronously, honouring stream resets so fresh results replace previously loaded branches. `load_opts` go to `load_thread_assigns/3`.

# `load_thread_assigns`

# `load_thread_maybe_async`

# `max_depth`

# `maybe_include_descendants_of`

For a reply page (the URL has a level), the focused reply and the depth down to which its descendants are also loaded: one max depth below it.

# `maybe_include_path_ids`

# `maybe_subscribe`

# `prepare_reply_assigns`

# `rejoin_load_opts`

How to load a thread in the join after a reconnect, from what the browser had loaded and showed of it (`thread_rejoin`, see `thread_live.hooks.js`). `nil` when it should load as usual: on a first visit, for a thread that wasn't on the page, or once the reader changes the view (`reset_stream`).

# `reply`

# `send_thread_updates`

# `sigil_p`
*macro* 

# `thread_init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
