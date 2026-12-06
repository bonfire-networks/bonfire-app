# `Bonfire.Social.TrendingLinksCacheWorker`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/workers/trending_links_cache_worker.ex#L2)

Oban worker that warms the trending links cache periodically.

This ensures users see cached data immediately without triggering
slow queries from the UI. Configure in runtime.exs crontab:

    {"@hourly", Bonfire.Social.TrendingLinksCacheWorker, max_attempts: 1}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
