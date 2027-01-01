# `Bonfire.Me.Users`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/users/users.ex#L1)

A User represents a visible identity within the system belonging to an Account (see `Bonfire.Me.Accounts`) and having a Profile (see `Bonfire.Me.Profiles`) and a Character identified by a username (see `Bonfire.Me.Characters`).

# `changeset_extra`

```elixir
@type changeset_extra() ::
  Bonfire.Data.Identity.Account.t() | :remote | :no_account | :no_account
```

# `changeset_name`

```elixir
@type changeset_name() :: :create
```

# `ap_receive_activity`

# `by_account`

Gets users by account.

## Examples

    > Bonfire.Me.Users.by_account(%Bonfire.Data.Identity.Account{id: "account_id"})
    [%Bonfire.Data.Identity.User{}]

    > Bonfire.Me.Users.by_account!("account_id")
    [%Bonfire.Data.Identity.User{}]

# `by_account!`

# `by_acct`

Finds a user by `username`, `@username`, `username@this-instance` or `username@remote.domain`;
a remote one is fetched over webfinger when ActivityPub is enabled. Used by Mastodon's
`/api/v1/accounts/lookup`, through GraphQL `user(filter: {username:})`.

# `by_ap_id`

# `by_ap_id!`

# `by_canonical_uri`

Gets a user by canonical URI.

## Examples

    > Bonfire.Me.Users.by_canonical_uri("http://example.com")
    %Bonfire.Data.Identity.User{}

# `by_id`

Gets a user by ID.

## Examples

    > Bonfire.Me.Users.by_id("user_id")
    %Bonfire.Data.Identity.User{}

    > Bonfire.Me.Users.by_id(["user_id"])
    %Bonfire.Data.Identity.User{}

# `by_ids`

Gets multiple users by their IDs.

## Examples

    > Bonfire.Me.Users.by_ids(["user_id1", "user_id2"])
    [%Bonfire.Data.Identity.User{}, ...]

# `by_user_and_account`

Gets a user by username or user ID and account ID, useful for switch-user functionality.

Will throw an error if any of the account's users is blocked instance-wide by admins.

## Examples

    > Bonfire.Me.Users.by_user_and_account("username", "account_id")
    {:ok, %Bonfire.Data.Identity.User{}}

# `by_username`

Gets a user by username.

## Examples

    > Bonfire.Me.Users.by_username("username")
    %Bonfire.Data.Identity.User{}

# `by_username!`

Gets a user by username, raising an error if not found.

## Examples

    > Bonfire.Me.Users.by_username!("username")
    %Bonfire.Data.Identity.User{}

# `can_exceed_max_per_account?`

Whether `account` may have more user profiles than `max_per_account`: when the account is an instance admin, or when one of its profiles may `:invite` on the instance (instance moderators may by default, and so may anyone with a custom instance role that grants it). The signed-in profile (`opts[:current_user]`) is checked before the account's other profiles.

It costs one query for the admin flag when `account` doesn't have `instance_admin` loaded, then one `can?` check per profile in the worst case, so ask only when the account is at its cap, as `check_max_per_account!/2` does. Pass the account's profiles as `opts[:account_users]` when they are already loaded, else they are fetched. It does not cover other reasons to skip the cap (eg. an admin moving a profile into someone else's account): for those pass `skip_max_per_account: true` to `check_max_per_account!/2`.

# `changeset`

```elixir
@spec changeset(
  name :: changeset_name(),
  user :: Bonfire.Data.Identity.User.t(),
  params :: map(),
  extra ::
    Bonfire.Data.Identity.Account.t()
    | %{current_account: Bonfire.Data.Identity.Account.t()}
    | :remote
    | :no_account
) :: Ecto.Changeset.t()
```

# `check_active`

Checks if users are active.

## Examples

    iex> Bonfire.Me.Users.check_active([user1])
    [{:ok, %Bonfire.Data.Identity.User{}}]

    iex> Bonfire.Me.Users.check_active(user)
    {:ok, %Bonfire.Data.Identity.User{}}

# `check_active!`

# `check_max_per_account!`

Throws if `account` is already at its `max_per_account` cap of user profiles, unless `opts[:skip_max_per_account]` is set or `can_exceed_max_per_account?/2` says the account may have more (pass `current_user:` and `account_users:` in `opts` for it). Returns the list of the account's existing user ids (so callers can reuse it, e.g. for `check_active!`).

# `check_not_last_admin`

Returns an error if the given users include every member of the admin circle, so removing them would leave the instance without an admin.

# `clear_cache`

Clears cached values for testing. Call this in test setup/teardown.

# `count`

# `create`

# `create_remote`

Creates a remote user

# `directory_access`

Whether `context` (a socket, assigns or an API context) may see a directory shown to `show_to`, the value of `[Bonfire.UI.Me.UsersDirectoryLive, :show_to]`, which the users directory, the known instances page and `/api/v1/instance/peers` follow.

Returns `:ok`, or why not: `:disabled` (`:nobody`, or unset, ie. `nil` or `false`, for anyone but an admin), `:needs_login` (a visitor, for `:users` or `:admins`) or `:unauthorized` (a signed-in non-admin, for `:admins`). Each caller decides what an unset value means to it, and how to refuse.

## Examples

    iex> Bonfire.Me.Users.directory_access(:guests, %{})
    :ok

    iex> Bonfire.Me.Users.directory_access(:nobody, %{})
    :disabled

# `email_admins`

Emails each admin at their account's address, for what whoever runs the instance has to know (eg. a system alert, a failed payment job). Not the instance's sender address (`MAIL_FROM`), which is often a mailbox nobody reads. Returns the addresses emailed, so `[]` when no admin has an email address.

Opts: `html_body`, added to the plain text one.

Limits: it reads the admins from the database, so it raises when the database can't be reached (eg. a full disk); a caller that must still be heard then needs its own fallback, as `Bonfire.Common.Telemetry.SystemMonitor.send_alert/2` has. It sends one email per admin, in the calling process, so a caller that mustn't wait should call it from a task. An admin's account with no email address (eg. made from the console) is skipped, with a warning.

    iex> Bonfire.Me.Users.email_admins("Something needs an admin", "What happened")
    ["admin@example.local"]

# `enqueue_delete`

# `federation_module`

# `fetch_current`

Fetches the current user by ID.

## Examples

    > Bonfire.Me.Users.fetch_current("user_id")
    %Bonfire.Data.Identity.User{}

# `flatten`

# `format_actor`

# `get_current`

Gets the current user by ID.

## Examples

    iex> Bonfire.Me.Users.get_current(nil)
    nil

    > Bonfire.Me.Users.get_current("user_id")
    %Bonfire.Data.Identity.User{}

# `get_current`

# `get_in_account`

Like `get_current/2`, but only returns the user when the account actually has access to it: its own user, or a shared user it caretakes. Use for user/account pairings from untrusted input (e.g. URL params); the session's pairing was already validated when written.

# `get_only_in_account`

# `get_or_create_for_account`

A user of `account`: its existing one unless `new?: true` (the one with id `preferred_user_id:` when the account has several, else its first), otherwise a new one named `name`, its username the first of `handle_candidates` that's free, then each again with a random number after it (`_2` to `_99`, a few tries). Returns `{:error, :handle_exhausted}` when none is free.

# `get_or_create_for_external_author`

The user here for an author from another site (eg. a WordPress or Ghost author), by their email: the user of their account when they already have one, otherwise a new account (see `Bonfire.Me.Accounts.get_or_provision_by_email/1`, which sends nothing, so they can claim it later) with a user named `name`, its username the first free one of `handle_candidates` (see `get_or_create_for_account/4`).

# `get_or_create_service_character`

# `get_or_create_service_user`

# `get_owned_by_account`

Loads a profile for an owner-only operation. Unlike `get_in_account/2`, caretaker access to a shared profile does not qualify. Missing or malformed identifiers return nil.

# `ids_by_account`

# `indexing_object_format`

# `is_active?`

Checks if a user is active.

## Examples

    > Bonfire.Me.Users.is_active?(user)

# `is_first_user?`

# `list`

# `list_admins`

# `list_admins_and_moderators`

Lists the members of the instance's mod circle and its admins, once each: the admins query leaves out the moderators already listed.

# `list_boundarised_query`

# `list_declared_moderators`

Lists the people the instance shows as running it: its moderators (`list_moderators/1`, so its admins while it has none), with what a list of people shown needs preloaded. Cached for 6 hours, and cleared when someone is made or revoked a moderator or an admin. Pass the standard `:cache` opt (`cache: :refresh` busts it and recomputes).

# `list_instance_wide`

Lists the users who hold `verb` for the whole instance (see `Queries.instance_wide/2`): the admins, the mod circle, and anyone else the instance gave it to.

## Examples

    iex> Bonfire.Me.Users.list_instance_wide(:mediate)
    [%Bonfire.Data.Identity.User{}, ...]

# `list_moderators`

Lists the instance's moderators: the members of the mod circle. `make_admin/1` adds the admin circle only, so an admin is not a moderator unless added to it. An instance with no moderator (every one, until someone is added) has its admins stand in, so that what is sent to its moderators reaches someone. `opts` are those of `list_admins/1`, for that case.

## Examples

    iex> Bonfire.Me.Users.list_moderators()
    [%Bonfire.Data.Identity.User{}, ...]

# `list_paginated`

# `list_visible_moderators`

The instance's moderators that `viewer` (a user, a context, or `nil` for a visitor) may see, as the instance chose in `[Bonfire.Me.Users, :show_moderators_to]`: `:guests` (everyone, the default), `:users` (signed-in people only) or `:nobody`.

Use this, not `list_declared_moderators/1`, wherever the list is shown to someone, including in APIs. `opts` go to `list_declared_moderators/1`, eg. the cache options.

# `local_by_id_or_username`

Resolves a user id or (`@`-optional, with or without a leading `@`) username to an existing LOCAL user, or `nil`. A `name@domain` handle is local only when `domain` is this instance's own; a remote domain (or an email address) is rejected. Resolution only — does NOT preload the account (that is an `Accounts` concern; use `Accounts.preload_account/1` if you need it). Shared by the shared-user invite flow and the profile-transfer target resolution.

# `make_admin`

Grants a user superpowers. With `moderator: true`, makes them an instance moderator too (`make_moderator/2`): admins are not moderators otherwise. Needs `current_user:` (an instance admin) or `skip_boundary_check: true` in `opts`, else `{:error, :not_permitted}`.

# `make_moderator`

Makes a user an instance moderator: adds them to the mod circle. Their admin powers, if they have any, are not changed. Needs `current_user:` (an instance admin) or `skip_boundary_check: true` in `opts`, else `{:error, :not_permitted}`.

# `make_user`

# `maybe_count`

# `maybe_index_user`

# `moderators_visible?`

Whether `viewer` may see who moderates the instance. See `list_visible_moderators/1`.

# `own_by_account`

The profiles the account owns, without ones shared with it (`Bonfire.Me.SharedUsers`), eg. for an account-wide `undiscoverable` setting.

# `put_privacy_settings`

Saves a user's discoverability and search-indexing choices as settings, and returns the updated user.

Used both when a local account is created (from the signup form's toggles) and when a remote actor is first seen (from their `discoverable` / `indexable` ActivityPub properties), so a remote author's opt-out is honoured by the same consent check in `Bonfire.Search.maybe_index/3` that applies to local ones.

Both options are optional; `nil` leaves the corresponding setting untouched.

## Examples

    > put_privacy_settings(user, undiscoverable: true, unindexable: false)
    %Bonfire.Data.Identity.User{}

# `query_module`

# `remove_from_admin_circle`

Removes the user from the admin circle, unless that would leave the circle empty. Unchecked on purpose: it only ever drops powers (used by `revoke_admin/2` after its check, and when a profile becomes shared).

# `revoke_admin`

Revokes a user's superpowers. Needs `current_user:` (an instance admin) or `skip_boundary_check: true` in `opts`, else `{:error, :not_permitted}`.

# `revoke_moderator`

Takes a user out of the mod circle. Their admin powers, if they have any, are not changed. Needs `current_user:` (an instance admin) or `skip_boundary_check: true` in `opts`, else `{:error, :not_permitted}`.

# `schema_module`

# `search`

Searches for users.

## Examples

    > Bonfire.Me.Users.search("username")
    [%Bonfire.Data.Identity.User{}]

# `search_index_for`

Returns which search index a user should be indexed into — `:closed` if they opted out
of discovery (the `undiscoverable` setting), otherwise `:public`. Shared by per-user
indexing (`maybe_index_user/1`) and batched reindexing (`Bonfire.Me.Users.ReindexLocal`).

# `search_query`

Query for searching for users.

## Examples

    > Bonfire.Me.Users.search_query("search_term")
    %Ecto.Query{}

# `shared_responsibility?`

Whether more than one person looks after the instance, as admin or moderator. Counted by account, as one person can have several profiles.

# `transfer_to_account`

Transfers a user profile from its current account to `target_account` by re-pointing its single (1:1) `Accounted` row. Does NOT touch the `shared_user` mixin, so the profile stays a Person (no Organisation conversion).

## Options
- `:skip_max_per_account` — bypass the target account's `max_per_account` cap (e.g. for admin transfers).
- `:transfer_admin` — when the profile carries instance-admin, ALSO grant admin to the destination account. Default: admin is only revoked from the source and never carried over (a moved profile must not silently keep admin powers under the new account).
- `user` may also be a user id, and `target_account` an account's email, a local @username or a user id (standing for that user's account) (`{:error, :target_not_found}` if none matches); both are looked up only after the permission check.
- `:current_user` (an instance admin) or `skip_boundary_check: true` — required, else `{:error, :not_permitted}`.

# `update`

# `update_local_actor`

# `update_remote_actor`

Updates a remote user

---

*Consult [api-reference.md](api-reference.md) for complete listing*
