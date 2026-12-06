# `ActivityPub.Federator.Worker`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/workers/helpers/worker.ex#L1)

Helpers for workers to `use`

# `perform_job`

```elixir
@callback perform_job(Oban.Job.t()) :: Oban.Worker.result()
```

Does the job's work. The `perform/1` that `use` defines calls it, and snoozes the job when the work is rate limited.

# `note`

Adds a note to the job's `meta["notes"]`, which Federation Status shows with the job whatever its state: something an admin may want to look at though the job went on, e.g. an activity accepted with a signature over part of it only. Kept as `"kind: what"`, `what` inspected unless it is a string.

One UPDATE of the job's row. Does nothing without a job row (Oban's inline test mode, or a caller with no job).

# `worker_args`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
