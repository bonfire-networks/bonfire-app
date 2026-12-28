# `EctoSparkles.NPlus1Detector`
[🔗](https://github.com/bonfire-networks/ecto_sparkles/blob/main/lib/n_plus_1_detector.ex#L1)

Counts repeated queries within one unit of work (LiveView callback or render, HTTP request, Oban job) for N+1 detection.

`start/2` opens a scope in the process dictionary, `check/2` counts one query in it, and `finish/0` closes it and returns the counts. `EctoSparkles.NPlus1Reporter` calls them from telemetry span events and reports the offenders.

Scopes that open inside another one join it, so a query that each of 20 components runs once while rendering counts as 20 in the render. Queries that run outside a scope are not counted, so they can't be blamed on the next unit of work.

Queries are grouped by repo and SQL text. They are not grouped by call stack, because the frames that `Enum.map/2` and similar add would split the queries of one loop into several groups.

## Limits

- LiveView's `handle_info` has no telemetry span, so the queries it runs are not counted. The render that follows it is.
- Only queries of the process that opened the scope are counted. This misses a loop of preloads that Ecto runs in parallel, in Tasks.
- Values written into the SQL (instead of pinned with `^`) make each query look different.

Disabled unless `config :ecto_sparkles, :n_plus_1_detect, true` is enabled.

# `entry`

```elixir
@type entry() :: %{
  count: pos_integer(),
  varied?: boolean(),
  db_time: non_neg_integer(),
  stacktrace: Exception.stacktrace() | nil
}
```

# `check`

Counts one query in the open scope, given its telemetry metadata and DB time in `:native` units.

Only reads count (`SELECT` and `WITH`). Does nothing when disabled or outside a scope.

# `enabled?`

# `finish`

```elixir
@spec finish() :: %{required({module() | nil, String.t()}) =&gt; entry()} | nil
```

Closes the scope and returns its `%{{repo, query} => entry}`.

Returns `nil` when no scope is open, or when this only ends a scope that had joined another one.

# `start`

Opens a scope, or joins the one that is already open in this process.

A scope that was opened with another `generation` is replaced, as its end was missed. So is any open scope with `fresh?: true`, for units of work that never run inside another one but may not signal their end.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
