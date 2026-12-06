# `Bonfire.UI.Common.LogStreamManager`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/logs/log_stream_manager.ex#L1)

Owns the lifecycle of `Bonfire.UI.Common.LogStreamHandler` and the live (shared) filter for
the admin log-streaming LiveDashboard page.

The `:logger` handler is attached **only while at least one viewer has the page open** (ref
counted via process monitors) and **only when the `LIVE_DASHBOARD_LOGGER` env is `"true"`**
— the same flag that already gates the Request Logger. When no one is watching, there is
zero logging overhead.

The filter is global (one handler), so it is shared across simultaneous viewers; changes are
broadcast as `{:log_filter_changed, filter}` on `LogStreamHandler.topic/0` so every open page
reflects the currently-applied filter.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `current_filter`

The currently-applied (shared) filter, so a newly-opened page can show it.

# `enabled?`

Whether log streaming is allowed in this environment (gated by `LIVE_DASHBOARD_LOGGER`).

# `set_filter`

Update the shared source filter and push it into the running handler.

# `start_link`

# `viewer_joined`

Register the calling LiveView process as a viewer; attaches the handler on the first viewer.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
