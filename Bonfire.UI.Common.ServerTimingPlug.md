# `Bonfire.UI.Common.ServerTimingPlug`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/server_timing_plug.ex#L1)

Plug that adds Server-Timing headers to HTTP responses and records to the profiler dashboard.

Enabled when `PAGE_PROFILER_ENABLED=true`. Metrics are visible in browser
DevTools (Network → Timing tab) and in `/admin/system/page_profiler`.

Tracks: plug pipeline, router overhead, DB queries, LV mount/handle_params,
and dead render time (computed as total minus tracked phases).

# `accumulate_custom`

Accumulates a custom timing metric (atom or string key, microseconds). Adds to any existing value.

# `record_custom`

Records a custom timing metric (atom or string key, microseconds). Overwrites if key exists.

# `record_db_query`

Accumulates DB query time and count. Called by the Ecto telemetry handler.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
