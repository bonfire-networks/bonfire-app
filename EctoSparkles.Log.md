# `EctoSparkles.Log`
[🔗](https://github.com/bonfire-networks/ecto_sparkles/blob/main/lib/log.ex#L2)

Log Ecto queries, and output warnings for slow or possible n+1 queries

To set up, simply add `EctoSparkles.Log.setup(YourApp.Repo)` in your app's main `Application.start/2` module.

# `format_log`

# `handle_event`

# `inline_params`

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
