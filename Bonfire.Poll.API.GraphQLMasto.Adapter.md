# `Bonfire.Poll.API.GraphQLMasto.Adapter`
[🔗](https://github.com/bonfire-networks/bonfire_poll/blob/main/lib/api/graphql_masto_adapter.ex#L3)

Translates Mastodon poll requests into the shared GraphQL API.

# `create_poll`

Creates a poll through GraphQL, preserving the status adapter's resolved audience.

# `read_poll`

Loads the shared GraphQL poll representation for both status and poll responses.

# `show_poll`

GET /api/v1/polls/:id.

# `vote_on_poll`

POST /api/v1/polls/:id/votes; translates option indices into GraphQL choice IDs.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
