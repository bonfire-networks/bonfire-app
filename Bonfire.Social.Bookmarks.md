# `Bonfire.Social.Bookmarks`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/bookmarks.ex#L1)

Mutate or query bookmarks (similar to likes but only visible to the creator of the bookmark)

Bookmarks are implemented on top of the `Bonfire.Data.Edges.Edge` schema (see `Bonfire.Social.Edges` for shared functions)

# `base_query`

# `bookmark`

Bookmarks an object for a user.

## Examples

    iex> Bonfire.Social.Bookmarks.bookmark(user, object)
    {:ok, %Bonfire.Data.Social.Bookmark{}}

# `bookmarked?`

Checks if a user has bookmarked an object.

## Examples

    iex> Bonfire.Social.Bookmarks.bookmarked?(user, object)
    true

# `by_bookmarked`

Retrieves bookmark(er)s for an object.

## Examples

    iex> Bonfire.Social.Bookmarks.by_bookmarked(object)
    [%Bonfire.Data.Social.Bookmark{}, ...]

# `by_bookmarker`

Retrieves bookmarked objects by a subject.

## Examples

    iex> Bonfire.Social.Bookmarks.by_bookmarker(user)
    [%Bonfire.Data.Social.Bookmark{}, ...]

# `count`

Counts bookmarks based on filters and options.

## Examples

    iex> Bonfire.Social.Bookmarks.count([subject: user_id], [])
    5

    iex> Bonfire.Social.Bookmarks.count(user, object)
    1

    iex> Bonfire.Social.Bookmarks.count(object, [])
    10

# `get`

Retrieves a bookmark by subject and object.

## Examples

    iex> Bonfire.Social.Bookmarks.get(user, object)
    {:ok, %Bonfire.Data.Social.Bookmark{}}

# `get!`

Retrieves a bookmark edge, raising an error if not found.

# `list_by`

Lists bookmarks by a specific user.

## Examples

    iex> Bonfire.Social.Bookmarks.list_by(user_id, current_user: me)
    [%Bonfire.Data.Social.Bookmark{}, ...]

# `list_my`

Lists the current user's bookmarks.

## Examples

    iex> Bonfire.Social.Bookmarks.list_my(current_user: me)
    [%Bonfire.Data.Social.Bookmark{}, ...]

# `list_of`

Lists bookmark(er)s of a specific object or objects.

## Examples

    iex> Bonfire.Social.Bookmarks.list_of(object_id)
    [%Bonfire.Data.Social.Bookmark{}, ...]

# `query`

# `query_module`

# `schema_module`

# `unbookmark`

Removes a bookmark from an object for a user, if one exists

## Examples

    iex> Bonfire.Social.Bookmarks.unbookmark(user, object)
    :ok

---

*Consult [api-reference.md](api-reference.md) for complete listing*
