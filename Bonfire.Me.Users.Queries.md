# `Bonfire.Me.Users.Queries`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/users/users_queries.ex#L1)

Queries for `Bonfire.Me.Users`

# `admins`

Returns the query to list admin users.

# `base_by_id`

# `base_query`

# `by_account`

Finds users by account ID.

## Examples

    iex> Bonfire.Me.Users.Queries.by_account("account_id")

# `by_canonical_uri`

Finds a user by canonical URI.

## Examples

    iex> Bonfire.Me.Users.Queries.by_canonical_uri("canonical_uri")

# `by_id`

Gets a user by ID.

## Examples

    iex> Bonfire.Me.Users.Queries.by_id("user_id")

# `by_ids`

Builds a query for fetching multiple users by their IDs.

## Examples

    iex> Bonfire.Me.Users.Queries.by_ids(["id1", "id2"])

# `by_user_and_account`

Finds a user by username or user ID and account ID.

## Examples

    iex> Bonfire.Me.Users.Queries.by_user_and_account("username_or_user_id", "account_id")

# `by_username_or_id`

Finds a user by username or ID.

## Examples

    iex> Bonfire.Me.Users.Queries.by_username_or_id("username_or_id")

# `by_username_query`

Finds a user by username.

## Examples

    iex> Bonfire.Me.Users.Queries.by_username_query("username")

# `context_module`

# `count`

Counts the number of users.

## Examples

    iex> Bonfire.Me.Users.Queries.count(:all)

    iex> Bonfire.Me.Users.Queries.count(:local)

    iex> Bonfire.Me.Users.Queries.count(:remote)

# `current`

Returns for the current user based on the user ID.

## Examples

    iex> Bonfire.Me.Users.Queries.current("user_id")

# `current`

Returns for the current user based on the user ID and account ID.

## Examples

    iex> Bonfire.Me.Users.Queries.current("user_id", "account_id")

# `current_in_account`

Like `current/2` but only matching when the account actually has access to the user: their own accounted row, or a caretaker-account link when acting as a shared user (the switch-user list includes those via `SharedUsers.by_account`). `current/2` is a loader whose account join merely selects the preloaded context; use this for user/account pairings that come from untrusted input.

# `current_owned_by_account`

Loads a profile only for its owning account; shared-profile caretakers are not owners.

# `instance_wide`

Returns the query to list the users who hold `verb` for the whole instance, as `Bonfire.Boundaries.can?(user, verb, :instance)` says they do: an admin (the account flag is read before any grant), or whoever is granted the verb on the instance ACL, directly or through a circle they are in, unless they are denied it the same way. The roles of the instance (the admin and mod circles, or any other) give it by grants, so they are all covered.

# `join_peered`

# `list`

Lists all users, or local or remote users, or users by instance ID.

## Examples

    iex> Bonfire.Me.Users.Queries.list(:all)

    iex> Bonfire.Me.Users.Queries.list(:local)

    iex> Bonfire.Me.Users.Queries.list(:remote)

    iex> Bonfire.Me.Users.Queries.list({:instance, "instance_id"})

# `maybe_exclude_user_id`

# `query`

Queries for a user based on the given filter.

## Examples

    iex> Bonfire.Me.Users.Queries.query(id: "some_id")

    iex> Bonfire.Me.Users.Queries.query(username: "some_username")

    iex> Bonfire.Me.Users.Queries.query(:invalid_filter)
    {:error, "Could not query"}

# `schema_module`

# `search`

Searches for users based on a text string.

## Examples

    iex> Bonfire.Me.Users.Queries.search("userna")

# `shared`

Narrows a users query to the shared users (the ones that organisations and teams are) when `shared?` is `true`, or to the users that are not shared when it is `false`.

# `user_proloads`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
