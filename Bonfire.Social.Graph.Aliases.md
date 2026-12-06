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

# `remove`

Removes an alias relationship between a user and a target.

## Examples

    iex> Bonfire.Social.Graph.Aliases.remove(user, target)

# `schema_module`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
