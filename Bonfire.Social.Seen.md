# `Bonfire.Social.Seen`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/seen.ex#L1)

Track seen/unseen status of things (usually `Activities`).

This module implements functionality to manage the seen/unseen status of objects (similar to read/unread status in other apps, but only indicates that it was displayed in a feed or other listing, not that they actually read it).

**Account-Based Tracking**: Seen status is tracked per Account, not per User. This means:
- When you mark something as seen with one profile, it will show as seen across all profiles under the same account
- For shared profiles (multiple accounts accessing the same user), each account maintains separate seen status

All functions accept either a User or Account struct as the subject. If a User is provided, it will be automatically normalized to their Account internally.

Seen is implemented on top of the `Bonfire.Data.Edges.Edge` schema (see `Bonfire.Social.Edges` for shared functions).

# `get`

Retrieves a Seen edge between a subject and an object.

Accepts either a User or Account struct. Tracking is account-based, so if a User is passed,
it will be normalized to their Account internally.

## Parameters

  - subject: The subject (user or account) of the Seen edge.
  - object: The object that was seen.
  - opts: Additional options for the query (optional).

## Examples

    iex> subject = %User{id: "user123"}
    iex> object = %Post{id: "post456"}
    iex> Bonfire.Social.Seen.get(subject, object)
    {:ok, %Seen{}}

# `get!`

  Similar to `get/3`, but raises an error if the Seen edge is not found.

# `last_date`

# `mark_seen`

Marks an object as seen by a user or account.

Accepts either a User or Account struct. Tracking is account-based, so if a User is passed,
it will be normalized to their Account internally.

## Parameters

  - subject: The user or account marking the object as seen.
  - object: The object(s) or ID(s) being marked as seen.

## Examples

    iex> user = %User{id: "user123"}
    iex> object = %Post{id: "post456"}
    iex> Bonfire.Social.Seen.mark_seen(user, object)
    {:ok, %Seen{}}

    iex> Bonfire.Social.Seen.mark_seen(user, "456")
    {:ok, %Seen{}}

# `mark_unseen`

Marks an object as unseen by a user or account.

Accepts either a User or Account struct. Tracking is account-based, so if a User is passed,
it will be normalized to their Account internally.

## Parameters

- subject: The user or account marking the object as unseen.
- object: The object or ID being marked as unseen.

## Examples

iex> user = %User{id: "user123"}
iex> object = %Post{id: "post456"}
iex> Bonfire.Social.Seen.mark_unseen(user, object)
{:ok, nil}

iex> Bonfire.Social.Seen.mark_unseen(user, "456")

# `normalize_subject`

Resolve a subject to its account (struct or id), or nil if none, resolving an account id already in the assigns/socket/opts (e.g. PersistentLive/badges) and, failing that, preloading a bare user's account. 

Non-raising: use for guest-possible read paths (e.g. the `:with_seen` preload).

# `normalize_subject!`

Like `normalize_subject/1` (same resolution + preload rescue), but flags the caller: a subject that HAS a current_user yet no resolvable account fires `err` (raises in tests; logs+rescues in prod), with a distinct message for the genuinely-unresolvable vs the merely-UNPRELOADED case. See issue #2220.

# `query`

Creates a query for Seen edges based on the given filters and options.

## Parameters

  - filters: A keyword list of filters to apply to the query.
  - opts: Additional options for the query.

## Examples

    iex> filters = [subjects: %User{id: "123"}]
    iex> opts = [limit: 10]
    iex> Bonfire.Social.Seen.query(filters, opts)
    #Ecto.Query<...>

# `query_module`

# `schema_module`

# `seen?`

Checks if a user or account has seen an object.

Accepts either a User or Account struct. Tracking is account-based, so if a User is passed,
it will be normalized to their Account internally.

## Parameters

  - user_or_account: The user or account to check.
  - object: The object to check if seen.

## Examples

    iex> user = %User{id: "user123"}
    iex> object = %Post{id: "post456"}
    iex> Bonfire.Social.Seen.seen?(user, object)
    true

---

*Consult [api-reference.md](api-reference.md) for complete listing*
