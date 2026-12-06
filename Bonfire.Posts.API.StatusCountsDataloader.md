# `Bonfire.Posts.API.StatusCountsDataloader`
[🔗](https://github.com/bonfire-networks/bonfire_posts/blob/main/lib/api/status_counts_dataloader.ex#L2)

Dataloader.KV source: posts per user and each user's newest post, batched per request in one query (`Posts.stats_for_users/1`).

# `data`

# `fetch`

# `last_post_at`

Resolver for `last_post_at` on a user or a group: the date of the newest post, nil without posts (masto-live-fixes decision 14). Same batch as `statuses_count`, so no extra query.

# `statuses_count`

Resolver for `statuses_count` on a user or a group, batched through the `:status_counts` source.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
