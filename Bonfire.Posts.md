# `Bonfire.Posts`
[🔗](https://github.com/bonfire-networks/bonfire_posts/blob/main/lib/posts.ex#L1)

An extension for [Bonfire](https://bonfire.cafe/) that handles:

- Creating and reading posts

## Handy commands

## Copyright and License

Copyright (c) 2020 Bonfire Contributors

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with this program.  If not, see <https://www.gnu.org/licenses/>.

# `any_by?`

Whether a user has posted at all.

For callers that only want the yes or no, such as offering somebody a nudge to write their first post: Postgres stops at the first row it finds, where counting walks every post they ever wrote to answer the same question.

    iex> any_by?(user_id)
    true

# `ap_publish_activity`

Publishes an ActivityPub activity for a post.

## Parameters

- `subject`: The subject of the activity.
- `verb`: The verb of the activity.
- `post`: The post to publish.

## Returns

`{:ok, activity}` on success, `{:error, reason}` on failure.

## Examples

    iex> Bonfire.Posts.ap_publish_activity(user, :create, post)
    {:ok, %ActivityPub.Activity{}}

# `ap_receive_activity`

Receives an incoming ActivityPub post.

## Parameters

- `creator`: The creator of the post.
- `activity`: The ActivityPub activity.
- `object`: The ActivityPub object.
- `circles`: The circles to publish to (default: `[]`).

## Returns

`{:ok, post}` on success, `{:error, reason}` on failure.

## Examples

    iex> Bonfire.Posts.ap_receive_activity(creator, activity, object)
    {:ok, %Post{}}

# `changeset`

Creates a changeset for a post.

## Parameters

- `action`: The action to perform (`:create`).
- `attrs`: Attributes for the post.

## Returns

A `%Changeset{}` for the post.

## Examples

    iex> Bonfire.Posts.changeset(:create, %{title: "New Post"})

# `count_for_user`

Count posts created by a single user.

Returns the number of posts as an integer, or nil if the user has no posts.

## Examples

    iex> count_for_user(user_id)
    42

    iex> count_for_user(nonexistent_user)
    nil

# `count_for_users`

# `count_total`

# `delete`

Deletes a post.

Note: You should use `Bonfire.Social.Objects.delete/2` instead.

## Parameters

- `object`: The post object to delete.
- `opts`: Options for deleting the post.

## Returns

`{:ok, deleted_post}` on success, `{:error, reason}` on failure.

## Examples

    iex> Bonfire.Posts.delete(post)
    {:ok, %Post{}}

# `draft`

TODO: Creates a draft post. Not implemented yet.

## Parameters

- `creator`: The creator of the draft post.
- `attrs`: Attributes for the draft post.

# `federation_module`

# `imported_schema`

The schema `publish_imported/3` publishes as for `author`, for reading the result back: `Bonfire.Articles.Article` when that extension is enabled for the author, else nil, meaning a post.

# `indexing_object_format`

Formats a post for search indexing.

## Parameters

- `post`: The post to format.
- `opts`: Formatting options.

## Returns

A map with formatted post data for indexing.

## Examples

    iex> Bonfire.Posts.indexing_object_format(post)
    %{id: "post_123", index_type: "Bonfire.Data.Social.Post", post_content: %{}, created: %{}, tags: []}

# `list_by`

Lists posts created by a user that are in their outbox and are not replies.

## Parameters

- `by_user`: The user whose posts to list.
- `opts`: Options for listing posts.

## Returns

A list of posts.

## Examples

    iex> Bonfire.Posts.list_by(user)
    [%Post{}, %Post{}]

# `list_paginated`

Lists posts with pagination.

## Parameters

- `filters`: Filters to apply to the query.
- `opts`: Options for pagination.

## Returns

A paginated list of posts.

## Examples

    iex> Bonfire.Posts.list_paginated([])
    %{edges: [%Post{}, %Post{}], page_info: %{}}

# `nomad`

Runs `action` as the `current_user` in `opts` through `Bonfire.Federate.ActivityPub.Nomad`: `:publish` as `publish/1` does, for a local `current_user`; through the `create_post` mutation, for a local user asking for GraphQL (`nomad_transport: :graphql`), or a user from elsewhere with a token for their Bonfire's GraphQL API (`bonfire_graphql_token`), giving back the post's `id` and its activity's `canonical_uri`; as a status, for a user from elsewhere with a token for their server's Mastodon API (`mastodon_api_token`); for anyone else, it refuses (`{:error, {:not_supported, :publish, transport}}`).

# `prepare_post_attrs`

# `publish`

Publishes a post.

## Parameters

- `opts`: Options for publishing the post.

## Returns

`{:ok, post}` on success, `{:error, reason}` on failure.

## Examples

    iex> Bonfire.Posts.publish(
      current_user: me, 
      boundary: "public",
      post_attrs: %{
        post_content: %{
          name: "test post title",
          html_body: "<p>epic html message</p>"
        }
      })
    {:ok, %Post{}}

# `publish`

# `publish_imported`

Publishes, as `author`, an article imported from elsewhere (eg. a Ghost article, a WordPress post): an `Article` when `Bonfire.Articles` is enabled for the author, else a post; backdated to `attrs.published_at` (so an old article doesn't surface as new); then records `attrs.canonical_url` as where it came from, which is how a later import finds it.

`attrs` has `name`, `summary`, `html_body` (as is: sanitise anything from a source you don't trust first), `published_at`, `canonical_url` and `uploaded_media`. `opts` go to `publish/1`, eg. `boundary:`, `to_circles:`, `context_id:`, `mentions:`.

# `query`

Queries posts.

## Parameters

- `filters`: Filters to apply to the query.
- `opts`: Query options.

## Returns

An Ecto query for posts.

## Examples

    iex> Bonfire.Posts.query([id: "post_123"])
    #Ecto.Query<>

# `query_by_origin`

Query for posts, optionally filtered by federation origin (`:local`, `:remote`, or `:all`/`nil`).
Reuses `query_base/1` (so it shares future-ULID filtering etc.) and the shared
`Bonfire.Federate.ActivityPub.Peered.filter_by_origin/2` for the local/remote semantics.

# `query_module`

# `query_paginated`

Queries posts with pagination.

## Parameters

- `filters`: Filters to apply to the query.
- `opts`: Options for pagination.

## Returns

A paginated query for posts.

## Examples

    iex> Bonfire.Posts.query_paginated([])
    #Ecto.Query<>

# `read`

Attempts to fetch a post by its ID, if the current user has permission to read it.

## Parameters

- `post_id`: The ID of the post to read.
- `opts`: Options, incl. current user.

## Returns

The post if found, `nil` otherwise.

## Examples

    iex> Bonfire.Posts.read("post_123")
    %Post{}

# `restore_imported`

Shows again a post hidden by `retract_imported/2`, when its source publishes it again. Safe to call on a post that was never hidden, which is how importers use it on every update (a `:hide` block can't be checked for).

# `retract_imported`

Hides, instance-wide, a post imported from elsewhere that its source no longer publishes (eg. a Ghost article unpublished or deleted, a WordPress post gone from its site), without deleting it, so its replies and likes are kept: out of the feeds, and unreadable even by direct link. `by` is who the moderation log records as hiding it (eg. its author). Reversed by `restore_imported/1`.

# `run_epic`

Runs a series of post `Bonfire.Epics` operations based on configured acts for this module.

## Parameters

- `type`: The type of epic operation to run.
- `options`: Options for the epic operation.
- `on`: The key in the epic assigns to return (default: `:post`).

## Returns

`{:ok, result}` on success, `{:error, reason}` on failure.

## Examples

    iex> Bonfire.Posts.run_epic(:publish, [])
    {:ok, %Post{}}

# `schema_module`

# `search`

Searches for posts.

## Parameters

- `search`: The search term to look for in the title, summary, or body.
- `opts`: Search options.

## Returns

A list of matching posts.

## Examples

    iex> Bonfire.Posts.search("example")
    [%Post{}, %Post{}]

# `search_query`

# `stats_for_users`

Posts per user and the id of each user's newest post, in one grouped query: `%{user_id => %{count: n, newest_id: id}}`. Ids are ULIDs, so the newest id carries the date (masto-live-fixes decision 12).

# `update`

# `update_changeset`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
