# `Bonfire.Common.Cache.BenchmarkHelpers`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/cache/benchmark_helpers.ex#L1)

Shared helpers for cache benchmarks (`CacheBackendBenchmark`, `StaticServingBenchmark`, etc.).

Provides:
- Cache flushing + GC between scenarios
- ETS + Nebulex memory measurement
- Byte formatting
- Benchee formatter for ETS size delta reporting

# `after_scenario`

Call in `after_scenario` to store the ETS delta for the current scenario.

# `cache_mem`

Total bytes used by all tracked cache ETS tables plus Nebulex Local/Coherent.

ETS tables are tracked via `:persistent_term` key `:cache_tables` — call
`init_cache_tables/0` once after starting your cache processes to register them.

# `cleanup`

Stop a list of GenServer pids and optionally remove temp directories.

# `flush_all`

Flush all known cache backends and run a full GC on all processes.

# `format_bytes`

# `init_cache_tables`

Snapshot ETS tables owned by cache processes started after `tables_before`.

Call before starting cache processes:
    tables_before = :ets.all() |> MapSet.new()

Then after starting:
    BenchmarkHelpers.init_cache_tables(tables_before)

# `record_scenario_name`

Call at the start of each scenario fn to record the scenario name.

# `snapshot_mem`

Snapshot current cache memory usage and record input name for ETS delta tracking. Call after flushing and warming, just before the benchmark iterations.

# `wrap_scenarios`

Wrap a scenario map so each scenario fn automatically records its name for ETS delta tracking.
Pass your raw `%{name => fun}` map and get back the same map with name-recording injected.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
