# `Bonfire.UI.Common.ServerTimingTelemetry`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/server_timing_telemetry.ex#L1)

Telemetry handlers for Server-Timing metrics collection.

This module attaches to various telemetry events (Ecto queries, Phoenix,
LiveView) and records timing data that gets included in Server-Timing
HTTP headers by `Bonfire.UI.Common.ServerTimingPlug`.

## Setup

Call `setup/1` during application startup, typically in your `Application.start/2`:

    def start(_type, _args) do
      Bonfire.UI.Common.ServerTimingTelemetry.setup(MyApp.Repo)
      # ... rest of supervision tree
    end

Or integrate with the existing `Bonfire.Common.Telemetry.setup/2`:

    # In Bonfire.Common.Telemetry
    Bonfire.UI.Common.ServerTimingTelemetry.setup(repo_module)

## Metrics Collected

- **Ecto queries**: Query time and queue time per database query
- **LiveView mount/render**: (optional) Component rendering times

# `detach`

Detaches all server timing telemetry handlers.

# `setup`

Attaches telemetry handlers for server timing collection.

## Parameters
- `repo_module` - The Ecto Repo module (e.g., `MyApp.Repo`)
- `opts` - Options:
  - `:include_liveview` - Also track LiveView mount/render times (default: false)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
