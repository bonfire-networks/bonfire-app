# `Bonfire.UI.Common.LogStreamHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/logs/log_stream_handler.ex#L1)

An Erlang `:logger` handler that fans every (matching) log event out over `Bonfire.Common.PubSub` so the admin LiveDashboard logs page can stream logs in real time.

Lifecycle (attach/detach) and the live filter are owned by `Bonfire.UI.Common.LogStreamManager` — this module only formats and broadcasts.

Filtering happens **at the source**: `:logger` enforces the handler `:level` first (cheapest gate), then `log/2` applies the optional `:query`/`:modules` filter carried in the handler config *before* formatting or broadcasting, so non-matching events never reach PubSub.

IMPORTANT: never call `Logger`/`Untangle` (or anything that logs) from inside `log/2` — it would feed back into this handler and loop. Hence the bare `try/catch` and raw `Phoenix.PubSub.broadcast/3` (not `Bonfire.Common.PubSub.broadcast/2`, which logs).

# `handler_id`

# `log`

`:logger` handler callback. `config` is the handler config map; our filter lives under `:config`.

# `topic`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
