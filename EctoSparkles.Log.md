# `EctoSparkles.Log`
[🔗](https://github.com/bonfire-networks/ecto_sparkles/blob/main/lib/log.ex#L2)

Log Ecto queries, and output warnings for slow or possible n+1 queries

To set up, simply add `EctoSparkles.Log.setup(YourApp.Repo)` in your app's main `Application.start/2` module.

# `format_log`

# `handle_event`

# `inline_params`

Puts the params into the query's placeholders, for logging.

When a param can't be rendered (eg. a map holding a string that isn't valid UTF-8, which can't be JSON-encoded), the query is returned with its placeholders, followed by the inspected params. It must not raise, as it runs in a telemetry handler, which `:telemetry` detaches for good if it raises. The inspected params are subject to `inspect/1`'s default limits, so long values are truncated.

# `log_query`

# `native_us`

Converts a telemetry `:native` time to microseconds (nil/garbage-safe: returns 0).

# `query_event`

The telemetry event id for the repo's queries (e.g. `[:bonfire, :common, :repo, :query]`),
derived from the repo's `:telemetry_prefix` config (falling back to Ecto's module-name default).
The canonical helper for every consumer of the repo query event.

# `setup`

# `telemetry_prefix`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
