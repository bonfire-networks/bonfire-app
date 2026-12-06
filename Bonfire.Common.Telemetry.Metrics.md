# `Bonfire.Common.Telemetry.Metrics`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/telemetry/telemetry_metrics.ex#L2)

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `metrics`

# `normal_scheduler_count`

How many normal schedulers are online, ie. how many cores the VM will use.

# `oban_worker_memory`

# `scheduler_percentages`

The percentage of wall time schedulers spent working between two `scheduler_sample/0` results.

Shared with `Bonfire.UI.Common.ProcessCpuDashboardPage`, which measures over its own refresh interval rather than the poller's fixed period.

# `scheduler_sample`

Ensures scheduler time is being tracked, and returns a sample to diff against later.

The flag is global and setting it is not free, so it is set once per calling process rather than on every sample.

# `scheduler_utilization`

Emits `[:vm, :cpu]` with the percentage of wall time schedulers spent working.

The BEAM's honest CPU number: unlike `cpu_sup` it is not fooled by container limits, and unlike run queue lengths it says how *busy* the schedulers were rather than how many were waiting.

`:erlang.statistics(:scheduler_wall_time)` counts cumulatively, so a percentage needs the previous sample. It lives in the calling process's dictionary, which works because `:telemetry_poller` invokes measurements from its own long-lived process, with no extra process and no `:persistent_term` (whose writes would force a global GC scan and would be the wrong trade every 10s). The first call after boot therefore emits nothing.

# `start_link`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
