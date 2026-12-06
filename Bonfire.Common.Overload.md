# `Bonfire.Common.Overload`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/overload.ex#L1)

A shared "instance overloaded" signal: one sampler GenServer computes a load level from cheap signals and stores/publishes it, so shedding consumers (the AP 429 plug, the browser fail-whale, etc) all read ONE source of truth and thresholds tune in one place.

`level/0` is a `:persistent_term` read: consumers on every request pay essentially nothing. One transition point emits to the three output channels (each ~free when unconsumed): the persistent_term snapshot (pull), `[:bonfire, :overload, :sample | :transition | :shed]` telemetry (observation: StormRecorder, dashboards, exporters), and a node-local PubSub broadcast on transitions (process fan-out: NotificationLive banner, storm overlay). Sustained `:hard` additionally raises an OTP alarm, which the existing `Bonfire.Common.Telemetry.SystemMonitor` alarm handler logs and can email.

Primary signal: BEAM run-queue depth (`:erlang.statistics(:total_run_queue_lengths_all)`): backlog, deliberately not CPU-utilization-percent (100% util with an empty queue is a busy node serving everyone fine). 

Hysteresis: escalate one level after `up_ticks` consecutive threshold-exceeding samples, de-escalate ONE level after `down_ticks` consecutive clear-for-that-level samples plus a cooldown after any `:hard` episode: get defensive fast, relax slowly, never flap on a single spike.

Modes (read per tick): 
- `:monitor` (DEFAULT: computes/publishes levels and would-shed telemetry but `level/0` returns `:ok`, so nothing sheds; observe the false-positive rate before flipping), 
- `:enforce`, 
- `:off`. 

`stand_down/2` temporarily forces `:ok` with auto-expiry (misfires, debugging-under-load), written to the persistent_term immediately, never blocked behind a busy pool.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `config`

The effective sampler config: knob values with their defaults, THE single source for both the sampler and the tuning card's baseline. Thresholds are multipliers of the machine's scheduler count.

# `level`

The effective level consumers act on: `:ok | :soft | :hard` (always `:ok` in `:monitor` mode or during a stand-down).

# `pressure`

The latest sample (for StormRecorder etc.), e.g. `%{run_queue: n}`.

# `raw_level`

The computed level regardless of mode/stand-down (what `:monitor` mode observes).

# `retry_after`

Adaptive Retry-After seconds — scales with how far past `:hard` the signal is and how long the episode has lasted.

# `shed`

Record a shed decision (the consumers call this on every 429/redirect): telemetry + log — false positives must be visible.

# `stand_down`

Temporarily force `:ok` for `duration_ms` (the admin 'stand down' button); takes effect immediately.

# `start_link`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
