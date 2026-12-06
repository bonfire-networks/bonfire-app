# `Bonfire.Boundaries.Scaffold.Users`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/scaffold/users.ex#L1)

Reads fixtures in configuration and creates a default boundaries setup for a user

# `create_default_boundaries`

Creates the default boundaries setup for a newly-created user.

## Parameters
  - `user`: The user for whom to create the default boundaries.
  - `opts`: Optional parameters for customizing the boundaries (such as whether the user is `undiscoverable` or requires `request_before_follow`)

## Examples

    > Bonfire.Boundaries.Scaffold.Users.create_default_boundaries(user)

# `create_missing_boundaries`

Creates any missing boundaries for an existing user. Used when the app or config has defined some new types of default boundaries.

## Parameters
  - `user`: The user for whom to create the missing boundaries.
  - `opts`: Optional parameters for customizing the boundaries (not currently used)

## Examples

    > Bonfire.Boundaries.Scaffold.Users.create_missing_boundaries(user)

# `set_request_before_follow`

Sets whether following `user` needs their approval, on a user that already exists: `true` withholds the `everyone_may_follow` grant (leaving the ask to `everyone_may_request`), `false` gives it back. The same rule `create_default_boundaries/2` applies at creation with `request_before_follow`, for an account whose choice changes later (eg. a remote person who starts, or stops, approving followers by hand). Idempotent.

## Examples

    > Bonfire.Boundaries.Scaffold.Users.set_request_before_follow(user, true)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
