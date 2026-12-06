# `Bonfire.Me.API.FollowCountsDataloader`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/api/follow_counts_dataloader.ex#L1)

`Dataloader.KV` source for `followers_count` and `following_count`: accepted follows per user or
group, batched per request (`Follows.follow_counts_many/1`). Not the `FollowCount` row, which
counts pending requests too.

# `data`

Dataloader.KV source for follow counts.

# `fetch`

Batch fetch: each id to `%{object_count: followers, subject_count: following}`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
