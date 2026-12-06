# `Bonfire.Common.Telemetry.StormRecorder`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/telemetry/storm_recorder.ex#L1)

On-demand storm attribution recorder. Start it right before a load experiment (e.g. posting from a many-followers account), it snapshots system state every `interval_ms` into a bounded in-memory ring, auto-stops after its window, and `dump/1` prints a paste-able summary and returns the raw snapshots. Zero cost when not running: the telemetry handlers attach on `start` and DETACH on stop, nothing is measured between runs.

    StormRecorder.start(minutes: 60)
    # ... trigger the storm ...
    StormRecorder.dump()

Caller-class attribution relies on the `Logger.metadata(caller_class: ...)` convention (e.g. `:ap | :web | :oban`, NOT a fixed list; classes are whatever the plugs/hooks declare) set by the AP/browser pipeline plugs and the Oban job-start hook; the AP workers' existing `Logger.metadata(action: op)` is picked up as a second dimension. Logger metadata lives in the pdict (`:"$logger_metadata$"`), so one call tags both log lines and telemetry, and `ProcessTree` reads let spawned Tasks inherit their origin's class. Unmarked processes count as `:unknown` (a large `:unknown` share is itself a finding).

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `dump`

# `start`

# `status`

# `stop`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
