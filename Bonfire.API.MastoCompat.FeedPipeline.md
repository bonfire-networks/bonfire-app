# `Bonfire.API.MastoCompat.FeedPipeline`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/feed_pipeline.ex#L2)

Masto-API preload specs (`feed_preloads/0`, `single_status_preloads/0`): the single source of truth for which associations
the Mastodon read paths preload, reused by the GraphQL resolvers (`social_api_graphql.ex`).

# `feed_preloads`

Preloads requested from the feed query (single source of truth for read endpoints).

# `single_status_preloads`

Preloads for loading a single status by id.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
