# `Bonfire.UI.Social.Benchmark`
[🔗](https://github.com/bonfire-networks/bonfire_ui_social/blob/main/lib/benchmark.ex#L1)

# `boundarise_strategies`

Benchmarks the boundarised :see/:read check under each `boundarise_strategy`, against EXISTING data — read-only, safe on production (run in `bin/bonfire remote`, where the no-Benchee fallback kicks in).

Options (env vars so they work the same in iex and mix):
- `BENCH_SUBJECTS=3` how many recent local users to benchmark as viewers (+ anon)
- `BENCH_LIMIT=20` feed page size
- `BENCH_THREAD_ID=...` thread for the replies scenario (uuid or ulid); defaults to the thread with the most replies
- `BENCH_TIME=5` seconds per Benchee scenario
- `BENCH_ITERATIONS=10` iterations per scenario in the no-Benchee fallback

# `feed_backend`

# `feed_component`

# `feed_explain`

Prints `EXPLAIN (ANALYZE, BUFFERS)` for a preset (atom) or `%FeedFilters{}`/map of filters —
the before/after artifact for index work. Uses the `return: :query` seam, so it explains the
CORE feed query (pre-preloads). Same env options as the benchmarks apply.

    Benchmark.feed_explain(:trending_discussions)
    Benchmark.feed_explain(%{sort_by: :reply_count}, current_user: me)

# `feed_full_backend`

# `feed_full_get`

# `feed_page`

# `feed_presets`

Benchmarks the custom-feed presets (discussions/media/trending) against EXISTING data —
read-only, safe on production (`bin/bonfire remote`, no-Benchee fallback).

Env options (in addition to `BENCH_SUBJECTS/BENCH_LIMIT/BENCH_TIME/BENCH_ITERATIONS`):
- `BENCH_PRESETS=local,trending_discussions` subset by (label) name
- `BENCH_TIME_LIMIT=0` override every scenario's time window (0 = unbounded — the variant
  that decides whether count-sort indexes pay off, see plan T1)

# `feed_queries_without_benchee`

# `feed_query_methods`

# `feed_render_page`

# `feed_sorts`

Benchmarks each `sort_by` over the same base feed — isolates sort cost from preset filters.

Env options: `BENCH_SORTS=reply_count,popularity_score` to subset;
`BENCH_BASE_PRESET=local`; plus the usual `BENCH_*`.

# `live_feed`

# `misc`

# `render_feed`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
