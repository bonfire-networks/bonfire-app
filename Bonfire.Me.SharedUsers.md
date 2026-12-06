# `Bonfire.Me.SharedUsers`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/users/shared_users.ex#L2)

Enables multiple people to share one identity, by associating one User with many Accounts. Context for `Bonfire.Data.SharedUser`

# `account_linked?`

Whether the given account co-manages the shared user via an account-only link (no specific user recorded), so it isn't among `list_linked_users`. One cheap existence check; the UI uses it to show a "You" row for the current account.

# `add_account`

# `add_accounts`

# `by_account`

# `by_username_and_account_query`

# `context_module`

# `create_remote`

Labels a remote non-`Person` actor with the AS2 type it arrived as, which is our record of what it actually is: it round-trips back out as the same type, and gives the UI something to show. Called (in place of `Users.create_remote/2`) for the types in `federation_module/0`; `opts[:actor_type]` carries the type, since picking this module discarded which of them it was.

# `federation_module`

# `init_shared_user`

# `list_accounts`

Lists the accounts currently linked to (co-managing) a shared user. Account-level: used for the permission check, not for display.

# `list_linked_users`

Lists the specific users co-managing a shared user (the roster's display identities: the invited users and the creator). Excludes each account's other personas, so nothing leaks. Preloads `:accounted` so the roster can offer account-level removal without a lookup.

# `mark_not_shared`

Marks a user in-memory as NOT a shared user, by setting its `:shared_user` assoc to a loaded `nil`. Lets code that classifies a known-never-shared actor (e.g. the service/instance actor) skip a DB preload of the assoc.

# `remove_account`

Removes a co-manager by their account id (unlinks the whole account). `opts[:current_account]`/`opts[:current_user]` is the acting identity, whose account must itself be linked.

# `remove_user`

Removes a co-manager identified by their user id or username; unlinks their whole account. The human-facing/GraphQL entry point; the roster's Remove button uses `remove_account/3` directly (it already holds the account id, so no lookup).

# `schema_module`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
