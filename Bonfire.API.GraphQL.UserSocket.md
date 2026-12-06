# `Bonfire.API.GraphQL.UserSocket`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/web/user_socket.ex#L1)

# `build_context`

Builds the Absinthe context only from a verified bearer token (the `token` connect param, or an `Authorization: Bearer` header), exactly like the HTTP GraphQL endpoint. Identity claimed in plain connect params is never trusted: without a valid token the socket is a guest (empty context).

# `connect`

# `id`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
