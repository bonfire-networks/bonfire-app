# `Bonfire.Social.Likes`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/likes.ex#L1)

Mutate, query, and federate likes (indicating appreciation for an activity or object).

This module provides functionality to manage and query likes, including creating, deleting, and listing likes.
It also handles federation of likes using ActivityPub.

Likes are implemented on top of the `Bonfire.Data.Edges.Edge` schema (see `Bonfire.Social.Edges` for shared functions)

# `ap_publish_activity`

Publishes an ActivityPub activity for a like.

## Parameters

  - subject: The subject of the like activity.
  - verb: The verb of the activity (:delete or other).
  - like: The like object.

## Examples

    iex> Bonfire.Social.Likes.ap_publish_activity(%User{id: "user123"}, :create, %Like{})
    {:ok, %ActivityPub.Object{}}

# `ap_receive_activity`

Receives and processes an ActivityPub like activity.

## Parameters

  - liker: The user performing the like action.
  - activity: The ActivityPub activity data.
  - object: The object being liked.

## Examples

    iex> activity = %{data: %{"type" => "Like"}}
    iex> object = %ActivityPub.Object{}
    iex> Bonfire.Social.Likes.ap_receive_activity(%User{id: "user123"}, activity, object)
    {:ok, %Like{}}

# `by_liked`

Lists likes for a specific object.

## Parameters

  - object: The object that was liked.
  - opts: Additional options for the query (optional).

## Examples

    iex> Bonfire.Social.Likes.by_liked(%Post{id: "post456"})
    [%Like{}, ...]

# `by_liker`

Lists likes created by a specific subject.

## Parameters

  - subject: The subject (usually a user) who created the likes.
  - opts: Additional options for the query (optional).

## Examples

    iex> Bonfire.Social.Likes.by_liker(%User{id: "user123"})
    [%Like{}, ...]

# `count`

Counts likes based on filters or for a specific user-object pair.

## Parameters

  - filters: A list of filters to apply when counting likes.
  - opts: Additional options for the query.

## Examples

    iex> Bonfire.Social.Likes.count([object: %Post{id: "post456"}])
    5

    iex> Bonfire.Social.Likes.count(%User{id: "user123"}, %Post{id: "post456"})
    1

# `do_like`

# `federation_module`

# `get`

Retrieves a Like edge between a subject and an object.

## Parameters

  - subject: The subject (usually a user) of the Like edge.
  - object: The object that was liked.
  - opts: Additional options for the query (optional).

## Examples

    iex> Bonfire.Social.Likes.get(%User{id: "user123"}, %Post{id: "post456"})
    {:ok, %Like{}}

# `get!`

  Similar to `get/3`, but raises an error if the Like edge is not found.

# `get_or_create_emoji`

# `like`

Records a like for an object.

## Parameters

  - liker: The user creating the like.
  - object: The object to be liked.
  - opts: Additional options for creating the like (optional).

## Examples

    iex> Bonfire.Social.Likes.like(%User{id: "user123"}, %Post{id: "post456"})
    {:ok, %Like{}}

# `liked?`

Checks if a user has liked an object.

## Parameters

  - user: The user to check.
  - object: The object to check for likes.

## Examples

    iex> Bonfire.Social.Likes.liked?(%User{id: "user123"}, %Post{id: "post456"})
    true

# `list_by`

Lists likes created by a specific user.

## Parameters

  - by_user: The user whose likes to list.
  - opts: Additional options for the query (optional).

## Examples

    iex> Bonfire.Social.Likes.list_by(%User{id: "user123"})
    %{edges: [%Like{}, ...], page_info: %{}}

# `list_my`

List the current user's likes.

## Parameters

  - opts: Additional options for the query.

## Examples

    iex> Bonfire.Social.Likes.list_my(current_user: %User{id: "user123"})
    %{edges: [%Like{}, ...], page_info: %{}}

# `list_of`

Lists likers of a specific object or objects.

## Parameters

  - object: The object or objects to find likers for.
  - opts: Additional options for the query (optional).

## Examples

    iex> Bonfire.Social.Likes.list_of(%Post{id: "post456"})
    %{edges: [%Like{}, ...], page_info: %{}}

# `list_paginated`

# `query`

Creates a query for Like edges based on the given filters and options.

## Parameters

  - filters: A keyword list of filters to apply to the query.
  - opts: Additional options for the query.

## Examples

    iex> filters = [subjects: %User{id: "user123"}]
    iex> opts = [limit: 10]
    iex> Bonfire.Social.Likes.query(filters, opts)
    #Ecto.Query<...>

# `query_module`

# `schema_module`

# `unlike`

Removes a like for an object.

## Parameters

  - liker: The user removing the like.
  - object: The object to be unliked.
  - opts: Additional options (optional).

## Examples

    iex> Bonfire.Social.Likes.unlike(%User{id: "user123"}, %Post{id: "post456"})
    {:ok, nil}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
