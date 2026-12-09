# `Bonfire.API.GraphQL.Pagination`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/pagination.ex#L1)

# `connection_paginate`

# `connection_paginate_with_count`

Resolves a Relay connection from an Ecto query: orders it by the id of its root schema, pages it (one query per page, cursors are offsets), and adds `pageInfo.totalCount` when the client selected it.

`query` should already carry the user's boundaries, so only what the user may see is listed and counted.

# `maybe_add_total_count`

Adds `total_count` to the `page_info` of a connection, but only when the client selected `pageInfo.totalCount`.

`query` should be the same boundaried query that was paged, so only what the user may see is counted. Costs one `COUNT` query (ordering dropped), run only when `totalCount` was requested.

# `page`

# `page_all`

# `pages`

# `pagination_args_filter`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
