# `Bonfire.Common.Telemetry.Storage`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/telemetry/telemetry_storage.ex#L1)

Keeps a short in-memory history per metric, so LiveDashboard charts open with context.

`metrics_history/1` is called only when a chart mounts, to backfill points from *before* the page was opened, which is exactly why it cannot be collected on demand, and why it is worth having during an incident and dead weight the rest of the time. So it ships **disabled in prod** and is enabled deliberately, eg. before a load test or while chasing a leak.

Configure under `config :bonfire_common, Bonfire.Common.Telemetry.Storage`:

  * `:enabled` — defaults to true outside prod, false in prod
  * `:history_buffer_size` — points kept per metric, default 50 (~8 min at the 10s poll)
  * `:metrics_filter` — list of metric name prefixes to keep. Defaults to `["vm."]` in prod, so that even when switched on it buffers only poll-driven metrics (~0.1 events/sec) rather than the per-request phoenix/ecto ones (hundreds/sec). Unset elsewhere, keeping every metric as before.

# `buffer_size`

How many points are kept per metric.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `enabled?`

Whether history is being collected at all.

# `handle_event`

# `keep_metric?`

Whether a metric is one we keep history for.

Matched on name prefix, so `"vm."` covers every VM metric without listing them.

# `metrics_history`

History for a metric, or `[]` when collection is off.

LiveDashboard calls this whenever a chart mounts, including when history is disabled and no
process is running, so a missing server is an empty chart rather than a crashed page.

# `start_link`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
