# `Bonfire.API.MastoCompat.Mappers.NotificationGroups`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/mappers/notification_groups.ex#L1)

Serializes grouped notification metadata and canonical REST entities.

# `from_groups`

Builds the grouped response with deduplicated account and status references.

    iex> Bonfire.API.MastoCompat.Mappers.NotificationGroups.from_groups([])
    %{"accounts" => [], "statuses" => [], "notification_groups" => []}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
