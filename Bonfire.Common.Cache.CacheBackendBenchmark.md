# `Bonfire.Common.Cache.CacheBackendBenchmark`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/cache/cache_backend_benchmark.ex#L1)

Benchmark comparing cache backends for latency and memory footprint:

- **Bonfire.Common.Cache** — default Cachex-backed cache
- **Cachex direct** — raw Cachex API
# - **Nebulex with Cachex** — Nebulex Cachex Adapter
- **Nebulex Local** — `Nebulex.Adapters.Local` (ETS)
- **Nebulex Coherent** — `Nebulex.Adapters.Coherent` (local + cluster invalidations)
- **Nebulex DiskLFU** — disk-only with LFU eviction
# - **Bonfire LocalDiskAdapter** — ETF files via `Cachex.Disk`

Run from IEx:

    Bonfire.Common.Cache.CacheBackendBenchmark.run()

Results are written to `cache_benchmark_results.html`.

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
