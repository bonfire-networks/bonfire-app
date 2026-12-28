# `ActivityPub.Federator.Worker`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/workers/helpers/worker.ex#L1)

What every Oban job that makes federation requests needs: waiting when rate limited, and cancelling what a retry would not change, with the reason for Federation Status to show.

A federation worker gets it by `use ActivityPub.Federator.Worker, queue: …` and doing its work in `perform_job/1`. A worker of the app that only sometimes asks other servers for something (eg. an import, or the check of a quote) does its work in `run_job/2`. A worker that does neither has its job fail when a host is rate limited, as there is nothing to make it wait.

# `perform_job`

```elixir
@callback perform_job(Oban.Job.t()) :: Oban.Worker.result()
```

Does the job's work. The `perform/1` that `use` defines calls it, and snoozes the job when the work is rate limited.

# `can_snooze?`

Whether this runs in a job that waits when rate limited (see `run_job/2`), so the HTTP client raises `RateLimitSnooze` rather than answering that it is rate limited.

# `identifier`

What a job is for, from its args: the id of the object it fetches, the id of the activity it receives or sends (which for one of our own can be a local id rather than a URL), or the `identifier` of an import. `nil` when the args name none.

    iex> ActivityPub.Federator.Worker.identifier(%{"op" => "fetch_remote", "id" => "https://example.local/objects/1"})
    "https://example.local/objects/1"
    iex> ActivityPub.Federator.Worker.identifier(%{"op" => "incoming_ap_doc", "params" => %{"id" => "https://example.local/activities/1"}})
    "https://example.local/activities/1"
    iex> ActivityPub.Federator.Worker.identifier(%{"media_id" => "1"})
    nil

# `note`

Adds a note to the job's `meta["notes"]`, which Federation Status shows with the job whatever its state: something an admin may want to look at though the job went on, e.g. an activity accepted with a signature over part of it only. Kept as `"kind: what"`, `what` inspected unless it is a string.

One UPDATE of the job's row. Does nothing without a job row (Oban's inline test mode, or a caller with no job).

# `run_job`

Does the work of an Oban job that makes federation requests (`fun`), and gives Oban the result to go by:

- rate limited, by the remote (a 429) or by our own limit per host: `{:snooze, seconds}`. Waiting costs no attempt, so it also works for a job with a single one
- a failure that a retry would not change (eg. we don't federate with the instance, or the object isn't there): `{:cancel, reason}`, which Federation Status shows, and which isn't reported as an error
- any other failure: `{:error, reason}`, retried if the job has attempts left

Workers that `use` this module do their `perform_job/1` through it. Any other worker whose work can fetch from other servers should call it in its `perform/1`, or a rate limit fails its job for good.

# `unwrap_remembered_error`

A failed fetch that is still remembered (`ActivityPub.Federator.Fetcher.cache_fetch_error/2`) reaches a job as `{:error, {:remote_error, reason}}`: it is read as the fetch gave it (`{:error, reason}`), so that gone from its origin is cancelled and no answer is retried, as when it was fetched now.

# `worker_args`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
