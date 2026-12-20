# `Bonfire.Common.Telemetry`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/telemetry/telemetry.ex#L1)

Boot-time wiring for logging/telemetry integrations (OTel, Sentry, Ecto/Oban/LiveView handlers), plus the span-end N+1 reporting handlers.

## Process-context conventions

There are exactly TWO sanctioned ways to keep per-request/per-process context in the process dictionary, don't add a third, join a tier:

- **Tier 1: inherited, set-once request/job CONTEXT** (e.g. `caller_class`, `action`): use `Logger.metadata/1`. It tags every log line AND is readable by telemetry consumers via `ProcessTree.get(:"$logger_metadata$")`, which walks ancestors so spawned Tasks attribute to their origin. Only set-once values belong here: ProcessTree returns the WHOLE metadata map of the NEAREST ancestor that has any, so a process writing its own metadata shadows every inherited key for itself and its descendants — mutable writes here would silently break `caller_class` attribution (degrading it to `:unknown`).

- **Tier 2: mutable process-local instrumentation state** (timing accumulators like `:server_timing_start`/`:server_timing_custom`, detector state like `EctoSparkles.NPlus1Detector`'s counts): plain namespaced pdict keys via `Process.put/get`, NEVER `Logger.metadata` (per-write map rebuilds, log-line leakage, and the shadowing hazard above). Local reads/writes only.

# `handle_event`

# `setup`

# `setup_liveview_debugging`

# `setup_oban`

# `setup_opentelemetry`

# `setup_server_timing`

# `setup_system_monitor`

Puts `Bonfire.Common.Telemetry.SystemMonitor` in place of OTP's default handler of `:alarm_handler`, so the alarms set by `os_mon` (disk almost full, memory high), `Bonfire.Common.Telemetry.DiskSpace` (disk low, whose checks start here) and `Bonfire.Common.Overload` are logged and emailed. The alarms already set are handed over.

Does nothing when `:alarm_handler` isn't running (`sasl` not started) or the monitor is already registered. The handler isn't supervised: if it raises, `:gen_event` removes it and alarms go unreported until the next start.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
