# `EctoSparkles.NPlus1Reporter`
[🔗](https://github.com/bonfire-networks/ecto_sparkles/blob/main/lib/n_plus_1_reporter.ex#L1)

Reports what `EctoSparkles.NPlus1Detector` counted: attaches telemetry handlers to the spans of Phoenix LiveView, LiveComponents, the Phoenix router and Oban, which open a scope when the span starts and log ONE consolidated warning when it ends, for queries repeated ≥ the threshold (`config :ecto_sparkles, :n_plus_1_threshold`, default 3).

For each query, the warning shows how many times it ran, its total DB time, whether its params varied (a likely N+1) or were the same each time (better cached or passed down), and where it came from if the repo is configured with `stacktrace: true`. Params are never logged.

Attach once at application start: `EctoSparkles.NPlus1Reporter.setup()`. The handlers run IN the LiveView/request/job process. On `:exception` spans the counts are cleared WITHOUT reporting. No handlers are attached when detection is off (the recommended prod default).

# `detach`

# `setup`

Attach the handlers — a no-op unless `NPlus1Detector.enabled?/0` (so callers can
invoke it unconditionally at boot or after flipping the config, and detection off means ZERO
attached handlers). Idempotent; pass `events:` to override the span list.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
