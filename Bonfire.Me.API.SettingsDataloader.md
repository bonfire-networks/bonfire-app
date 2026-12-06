# `Bonfire.Me.API.SettingsDataloader`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/api/settings_dataloader.ex#L2)

`Dataloader.KV` source: each user's `Bonfire.Data.Identity.Settings` row (its id is the user's),
batched per GraphQL request, so a field that reads a user setting (`discoverable`) costs one
query per page instead of one per user. Mirrors `Bonfire.Me.API.FollowCountsDataloader`.

# `data`

# `fetch`

Batch fetch: each user id to its `%Settings{}`, or nil when the user has none stored.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
