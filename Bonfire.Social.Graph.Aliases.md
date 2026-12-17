# `Bonfire.Social.Graph.Aliases`
[🔗](https://github.com/bonfire-networks/bonfire_social_graph/blob/main/lib/aliases.ex#L1)

Implements aliases (i.e. "also known as") for characters in Bonfire.

This module provides functionality for managing aliases, including adding,
removing, and querying aliases. It also implements ActivityPub federation
for the "Move" activity.

# `add`

Adds an alias to a user, linking it to a another character.

## Examples

    iex> Bonfire.Social.Graph.Aliases.add(user, target)
    {:ok, %Alias{}}

# `all_by_object`

Retrieves all aliases for a given object (i.e target).

## Examples

    iex> Bonfire.Social.Graph.Aliases.all_by_object(object)
    [%Alias{}, ...]

# `all_by_subject`

Retrieves all aliases for a given subject.

## Examples

    iex> Bonfire.Social.Graph.Aliases.all_by_subject(user)
    [%Alias{}, ...]

# `all_objects_by_subject`

Retrieves all aliased objects for a given subject.

## Examples

    iex> Bonfire.Social.Graph.Aliases.all_objects_by_subject(user)
    [%Object{}, ...]

# `all_subjects_by_object`

Retrieves all alias subjects for a given object (i.e target).

## Examples

    iex> Bonfire.Social.Graph.Aliases.all_subjects_by_object(object)
    [%Subject{}, ...]

# `ap_publish_activity`

Publishes an ActivityPub activity for a move operation.

## Examples

    iex> Bonfire.Social.Graph.Aliases.ap_publish_activity(subject, :move, target)

# `ap_receive_activity`

Processes an incoming ActivityPub Move activity.

## Examples

    iex> Bonfire.Social.Graph.Aliases.ap_receive_activity(subject, activity, origin_object)
    {:ok, :moved}

# `exists?`

Checks if an alias relationship exists between a subject and a target.

## Examples

    iex> Bonfire.Social.Graph.Aliases.exists?(subject, target)
    true

# `federation_module`

# `get`

Retrieves an alias between a subject and an object, if one exists

## Examples

    iex> Bonfire.Social.Graph.Aliases.get(subject, object)
    {:ok, %Alias{}}

# `get!`

# `list_aliased`

Lists entities who aliased a a given user.

## Examples

    iex> Bonfire.Social.Graph.Aliases.list_aliased(user)
    [%AliasedEntity{}, ...]

# `list_aliases`

Lists aliases for a given user.

## Examples

    iex> Bonfire.Social.Graph.Aliases.list_aliases(user)
    [%Alias{}, ...]

# `list_my_aliased`

Lists entities who aliased the current user.

## Examples

    iex> Bonfire.Social.Graph.Aliases.list_my_aliased(current_user)
    [%AliasedEntity{}, ...]

# `list_my_aliases`

Lists aliases for the current user.

## Examples

    iex> Bonfire.Social.Graph.Aliases.list_my_aliases(current_user)
    [%Alias{}, ...]

# `move`

Initiates a move operation for migrating a local user to another instance.

## Examples

    iex> Bonfire.Social.Graph.Aliases.move(subject, target)
    {:ok, :moved}

# `query`

# `query_module`

# `rel_me_urls`

The addresses of a user's profile that a page's rel=me link must point to, for the link to count as verified for them.

Limitation: only the local profile addresses, not other places the user may put on their page (eg. a handle on another instance).

# `remove`

Removes an alias relationship between a user and a target.

## Examples

    iex> Bonfire.Social.Graph.Aliases.remove(user, target)

# `schema_module`

# `users_with_verified_link_on_host`

The users who have a link on `host` (or a subdomain of it, or its `www.` form) among their aliases that is verified for them: the link media's metadata lists the user under `rel_me.verified` (the page links back to their profile, see `add/3`) or `verified` (they signed in with the provider), see `verified_for?/2`.

Reads the metadata of every link media aliased that lists someone, with no index on it, so use it for an occasional lookup, not in a feed. Limitation: a link verified before the lists existed (stored as `true`) counts for nobody. Returns users, or `[]` when there is none or `bonfire_files` isn't there.

# `verified_for?`

Whether a link media's `metadata` says the link is verified for `user`: the user's id is listed under `rel_me.verified` (the page links back to their profile, see `add/3`) or `verified` (they signed in with the provider).

Limitations: a link verified before the lists existed (stored as `true`) is verified for nobody, and a listed user stays listed even if the page stops linking back. Use `users_with_verified_link_on_host/1` to find users from a host instead.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
