# `Bonfire.UI.Common.PageTimingTelemetry`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/profiling/page_timing_telemetry.ex#L1)

Telemetry handler for LiveView and router events. Records timing to the
process dictionary for correlation with the HTTP request in `ServerTimingPlug`.

Captures: router dispatch start (plugs metric), mount start (router overhead),
mount stop (disconnected only), and handle_params stop (disconnected only).

Called during application startup via `setup/0`.

# `detach`

# `setup`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
