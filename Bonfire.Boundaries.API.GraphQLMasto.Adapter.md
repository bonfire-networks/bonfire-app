# `Bonfire.Boundaries.API.GraphQLMasto.Adapter`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/api/graphql_masto_adapter.ex#L2)

Mutes/Blocks API endpoints for Mastodon-compatible client apps, powered by the GraphQL API

# `account_lists`

Get lists (circles) owned by the current user that contain the specified account.

Mastodon API: GET /api/v1/accounts/:id/lists
Returns an array of List objects (or empty array if account is not in any lists).

# `add_to_list`

Add accounts to a list.

Expects `account_ids` param with an array of account IDs to add.

Endpoint: POST /api/v1/lists/:id/accounts

# `block_account`

Block an account

# `blocks`

List blocked accounts for current user

# `create_list`

Create a new list.

Endpoint: POST /api/v1/lists

# `delete_list`

Delete a list.

Endpoint: DELETE /api/v1/lists/:id

# `do_block_user`

# `do_mute_user`

# `do_unblock_user`

# `do_unmute_user`

# `graphql`

# `list_accounts`

Get accounts in a list.

Returns an array of Mastodon Account objects for all members of the list.

Endpoint: GET /api/v1/lists/:id/accounts

# `lists`

Get all lists owned by the authenticated user.

Returns an array of Mastodon List objects. System circles (built-in and
stereotypes like followers/blocked) are filtered out, only user-created
circles are returned.

Endpoint: GET /api/v1/lists

# `liveql`

# `mute_account`

Mute an account

# `mutes`

List muted accounts for current user: silenced and not blocked, as Mastodon keeps the two apart

# `read_relationship`

The Mastodon Relationship of `user` to `target_id`, read through GraphQL; `notifying?` is the caller's to know (bells live in `bonfire_notify`).

# `remove_from_list`

Remove accounts from a list.

Expects `account_ids` param with an array of account IDs to remove.

Endpoint: DELETE /api/v1/lists/:id/accounts

# `show_list`

Get a specific list by ID.

Endpoint: GET /api/v1/lists/:id

# `unblock_account`

Unblock an account

# `unmute_account`

Unmute an account

# `update_list`

Update a list (change title).

Endpoint: PUT /api/v1/lists/:id

---

*Consult [api-reference.md](api-reference.md) for complete listing*
