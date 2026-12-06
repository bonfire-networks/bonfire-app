# `Bonfire.UI.Common.LogStreamPage`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/logs/log_stream_page.ex#L1)

LiveDashboard page that streams `Logger` output in real time.

Enable by running with `LIVE_DASHBOARD_LOGGER=true`, then visit `/admin/system/logs`. The `:logger` handler is attached only while this page is open (see `Bonfire.UI.Common.LogStreamManager`) and filters at the source — the search box / level select narrow what is captured for *new* lines. Use the browser's find (Cmd/Ctrl+F) to search lines already in the buffer.

Rendering follows the upstream Request Logger page: rows are a LiveView **stream** (`phx-update="stream"`) so existing rows are never re-sent, capped via the stream `:limit` (selectable in the UI). Incoming events are coalesced on a short timer to keep DOM operations batched. Rows reuse LiveDashboard's own `log-level-*` / `logs-card` CSS, and Untangle's ANSI colors are converted to HTML via `AnsiToHTML`.

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
