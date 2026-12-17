# `Bonfire.Common.ObanTick`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/oban_tick.ex#L1)

An Oban worker that wakes itself up when there is something to do next, instead of running on a fixed schedule.

A worker does `use Bonfire.Common.ObanTick` and gives two callbacks:

- `run_due/0`: does what is due now.
- `next_tick_at/0`: when to run next (a `DateTime`), or nil when there is nothing to wait for.

After each run the worker schedules its next tick at `next_tick_at/0`. There is one tick per worker: a scheduled tick is moved, not added to (Oban `unique` with `replace`). When something is set up or changed that is due sooner than the tick (eg. a new subscription), `reschedule/2` moves the tick earlier. It never moves one later.

Limitations: a tick chain that is lost (the job discarded or deleted, or the queue cleared) stays lost until the worker is run again, so also run the worker from `Oban.Plugins.Cron` once a day, which restarts it; the tick is at best as exact as the `queue` it runs in. Alternative: when the rhythm is fixed, a plain `Oban.Plugins.Cron` entry, which needs no tick.

Options of `use`: `queue` (default `:scheduled`).

# `next_tick_at`

```elixir
@callback next_tick_at() :: DateTime.t() | nil
```

When to run next, or nil when there is nothing to wait for. Called after each run.

# `run_due`

```elixir
@callback run_due() :: any()
```

Does what is due now. Its result is ignored.

# `reschedule`

Makes sure the worker has a tick at `at` or sooner: makes one when there is none, moves a later one to `at`, and leaves a sooner one where it is. Returns `:ok`.

Limitation: it reads the waiting tick and then writes, so two calls at the same moment may both write; the worker's `unique` still leaves one tick, at the time of the last write.

# `run`

Runs the worker's `run_due/0`, then schedules its next tick (see `reschedule/2`) at its `next_tick_at/0`, if it gives one.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
