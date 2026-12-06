# `Bonfire.API.GraphQL.Auth`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/auth.ex#L1)

# `account_by`

# `build_context`

# `login`

Resolver for login mutation for Bonfire.API.GraphQL.CommonSchema

# `mark_new_session`

Absinthe middleware for a field that signs someone in: marks the request's session as one to start afresh (see `set_session_from_context/2`).

# `select_user`

# `set_context_from_resolution`

Puts the account/user data in Absinthe context (runs after on `login/3` resolver)

# `set_session_from_context`

Sets session cookie based on the Absinthe context set in `set_context_from_resolution/2` (called from router's `absinthe_before_send/2` )

# `token_new`

Issues a bearer token for `{account_id, username}`. It carries when it was issued, so revoking the account's other sessions (password or email change, reset) ends it.

# `token_verify`

Verifies a bearer token, returning `{:ok, {account_id, username}}`, or an error if it is invalid or was issued before the account's sessions were revoked. Costs one account lookup.

# `user_by`

# `user_by`

# `username`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
