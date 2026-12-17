# `Bonfire.Social.Graph.Follows`
[🔗](https://github.com/bonfire-networks/bonfire_social_graph/blob/main/lib/follows.ex#L1)

Module for handling follow relationships in the Bonfire social graph.

# `accept`

Accepts a follow request, publishes to feeds and federates.

Only for a follow request: any other kind is refused while still pending, as accepted as a follow a join request would make a follower and no member. `Bonfire.Social.Requests.accept/2` sends each kind to what decides it.

## Parameters

- `request`: A `Request` struct or its ID
- `opts`: Additional options including the current user

## Returns

`{:ok, follow}` on success, `{:error, reason}` on failure.

## Examples

    iex> Bonfire.Social.Graph.Follows.accept(request, current_user: acceptor)
    {:ok, %Follow{}}

# `accept_from`

Accepts a follow request, publishes to feeds and federates.

## Parameters

- `subject`: The requester
- `opts`: Additional options including the current user

## Returns

`{:ok, follow}` on success, `{:error, reason}` on failure.

## Examples

    iex> Bonfire.Social.Graph.Follows.accept_from(requester, current_user: acceptor)
    {:ok, %Follow{}}

# `all_by_object`

Lists all follows for an object.

## Parameters

- `user`: The object whose followers to list
- `opts`: Additional options

## Returns

List of follows.

## Examples

    iex> Bonfire.Social.Graph.Follows.all_by_object(user)
    [%Follow{}, ...]

# `all_by_subject`

Lists all follows by a subject.

## Parameters

- `user`: The user whose follows to list
- `opts`: Additional options

## Returns

List of follows.

## Examples

    iex> Bonfire.Social.Graph.Follows.all_by_subject(user)
    [%Follow{}, ...]

# `all_followed_outboxes`

Lists all followed outboxes for a user.

## Parameters

- `user`: The user whose followed outboxes to list
- `opts`: Additional options

## Returns

List of followed outbox IDs.

## Examples

    iex> Bonfire.Social.Graph.Follows.all_followed_outboxes(user)
    ["outbox_id_1", ...]

    iex> Bonfire.Social.Graph.Follows.all_followed_outboxes(user, include_followed_categories: true)
    ["outbox_id_1", "category_outbox_id_1", ...]

# `all_objects_by_subject`

Lists all objects followed by a subject.

## Parameters

- `user`: The user whose followed objects to list
- `opts`: Additional options

## Returns

List of followed objects.

## Examples

    iex> Bonfire.Social.Graph.Follows.all_objects_by_subject(user)
    [%FollowedObject{}, ...]

# `all_subjects_by_object`

Lists all subjects following an object.

## Parameters

- `user`: The object whose followers to list
- `opts`: Additional options

## Returns

List of follower subjects.

## Examples

    iex> Bonfire.Social.Graph.Follows.all_subjects_by_object(user)
    [%FollowerSubject{}, ...]

# `any_by_subject?`

Whether this user follows anybody at all.

For callers that only want the yes or no, such as offering somebody a nudge to follow their first person: Postgres stops at the first row, and nothing is loaded or preloaded to be thrown away.

    iex> Bonfire.Social.Graph.Follows.any_by_subject?(user)
    true

# `ap_publish_activity`

Publishes an ActivityPub activity for a follow-related action.

## Parameters

- `subject`: The subject of the activity
- `verb`: The verb of the activity (e.g., :delete)
- `follow`: The follow object or ID

## Returns

`{:ok, activity}` on success, `{:error, reason}` on failure.

## Examples

    iex> Bonfire.Social.Graph.Follows.ap_publish_activity(user, :delete, follow)
    {:ok, %ActivityPub.Activity{}}

# `ap_receive_activity`

Receives and processes an ActivityPub activity related to follows.

## Parameters

- `follower`: The follower
- `activity`: The ActivityPub activity
- `object`: The object of the activity

## Returns

`{:ok, result}` on success, `{:ignore, reason}` on failure or when ignored.

## Examples

    iex> Bonfire.Social.Graph.Follows.ap_receive_activity(follower, activity, object)
    {:ok, %Follow{}}

# `batch_follow`

Follows multiple objects at once, optimizing some operations.

## Parameters

- `follower`: The user who wants to follow
- `objects`: List of objects to be followed
- `opts`: Additional options

## Returns

`[{"object1_id", {:ok, result}}, {"object2_id", {:error, msg}}, ...]`

## Examples

    iex> batch_follow(me, [user1, user2])
    [{:ok, %Follow{}, ...], {:ok, %Request{}}]

# `count_followed`

Number of objects a subject follows — see `count_followers/2`.

# `count_followers`

Number of followers of an object (same visibility semantics as `page_follower_ids/2`), counted in SQL.

# `count_requests`

Number of follow requests waiting for `user` (not accepted, not ignored).

# `do_side_effects`

# `familiar_followers`

`{users, total}`: up to `limit` people `viewer` follows who follow `target`, for "Followed by". Not boundary-checked, like the followers pages; if follows become hideable, this must respect it.

# `federation_module`

# `follow`

Follows someone or something. In case of success, publishes to feeds and federates.

If the user is not permitted to follow the object, or the object is
a remote actor, it will instead send a request to follow.

## Parameters

- `user`: The user who wants to follow
- `object`: The object to be followed
- `opts`: Additional options

## Returns

`{:ok, result}` on success, `{:error, reason}` on failure.

## Examples

    iex> Bonfire.Social.Graph.Follows.follow(me, user2)
    {:ok, %Follow{}}

    iex> Bonfire.Social.Graph.Follows.follow(me, user3)
    {:ok, %Request{}}

# `follow_counts`

`{followers, following}` for `user`, accepted follows only, in one query. Not read from `Bonfire.Data.Social.FollowCount`, which counts pending requests too.

# `follow_counts_many`

`follow_counts/1` for many ids: `%{id => %{object_count: followers, subject_count: following}}`, accepted follows only. Ids with none map to zeros.

# `follow_status`

Checks the follow relationship status between a subject and an object.

## Parameters

- `subject`: The subject (follower or requester)
- `object`: The object (followed or requested)
- `opts`: Additional options

## Returns

- `Follow` if the subject is following the object
- `Request` if the subject has requested to follow the object
- `false` if there is no relationship

## Examples

    iex> Bonfire.Social.Graph.Follows.follow_status(user, user2)
    Follow

    iex> Bonfire.Social.Graph.Follows.follow_status(user, user3)
    Request

# `followed_ids`

Which of these objects a subject follows, as their ids, in one query (a batch `following?/2`). Requests still waiting are not follows, so are not in it. No boundary check, as in `following?/2`: whose follow it is is the question asked.

# `follower_ids`

Which of these subjects follow an object, as their ids, in one query: `followed_ids/2` from the other side, for "Follow back" in a list of people. Requests still waiting are not follows, and there is no boundary check, as there.

# `following?`

Checks if a subject is following an object.

## Parameters

- `subject`: The subject (follower)
- `object`: The object (followed)

## Returns

Boolean indicating if the subject is following the object.

## Examples

    iex> Bonfire.Social.Graph.Follows.following?(user, profile)
    true

# `get`

Gets a follow relationship between a subject and an object, if one exists.

## Parameters

- `subject`: The subject (follower)
- `object`: The object (followed)
- `opts`: Additional options

## Returns

`{:ok, follow}` if found, `{:error, :not_found}` otherwise.

## Examples

    iex> Bonfire.Social.Graph.Follows.get(user, profile)
    {:ok, %Follow{}}

# `get!`

  Gets a follow relationship between a subject and an object, raising an error if not found.

# `graphql_document`

The GraphQL mutation for `action` (`:follow` or `:unfollow`), taking the followed object's id (`$id`): run by the Mastodon API's follow and unfollow, and by `nomad/4` through GraphQL, so both send the same.

# `ignore`

Ignores a follow request.

As with `accept/2`, only for a follow request, and only the one asked (or a moderator of a group asked to be followed) may.

## Parameters

- `request`: The request to ignore
- `opts`: Additional options

## Returns

Result of the ignore operation.

## Examples

    iex> Bonfire.Social.Graph.Follows.ignore(request, current_user: user)
    {:ok, ignored_request}

# `list_followed`

Lists followed objects for a given user.

## Parameters

- `user`: The user whose followed objects to list
- `opts`: Additional options

## Returns

List of followed objects.

## Examples

    iex> Bonfire.Social.Graph.Follows.list_followed(user)
    [%Object{}, ...]

# `list_followers`

Lists followers for a given user.

## Parameters

- `user`: The user whose followers to list
- `opts`: Additional options

## Returns

List of followers.

## Examples

    iex> Bonfire.Social.Graph.Follows.list_followers(user)
    [%User{}, ...]

# `list_my_followed`

Lists followed objects for the current user.

## Parameters

- `current_user`: The current user
- `opts`: Additional options

## Returns

List of followed objects.

## Examples

    iex> Bonfire.Social.Graph.Follows.list_my_followed(current_user)
    [%Object{}, ...]

# `list_my_followers`

Lists followers for the current user.

## Parameters

- `current_user`: The current user
- `opts`: Additional options

## Returns

List of followers.

## Examples

    iex> Bonfire.Social.Graph.Follows.list_my_followers(current_user)
    [%User{}, ...]

# `maybe_follow`

Makes sure a follow exists, returning the existing one if it does, and following otherwise.

For callers that mean "be following this" rather than "record a new follow", where a repeat is ordinary rather than exceptional: Lemmy re-sends its `Follow` periodically to keep a subscription alive, and anything that couples following to another act (joining a group, say) issues it without knowing whether one is already there.

Answering from the existing row costs one indexed lookup and skips the boundary check, the transaction and the side effects, none of which have anything to decide about an act that already happened. Going through `follow/3` instead costs four round trips, an `Ecto.ConstraintError` with its stacktrace and an error log line, all for a normal occurrence.

## Examples

    iex> Bonfire.Social.Graph.Follows.maybe_follow(me, already_followed)
    {:ok, %Follow{}}

# `nomad`

Runs `action` (`:follow` or `:unfollow`) through `Bonfire.Federate.ActivityPub.Nomad`, as `follow/3` or `unfollow/3` do: for a local `current_user` it runs them; through our GraphQL API (`graphql_document/1`) when the opts ask for it (`nomad_transport: :graphql`); for a user from elsewhere with a token for their server's Mastodon API in `opts` (`mastodon_api_token`), it acts through that API; for anyone else, it refuses (`{:error, {:not_supported, action, transport}}`).

# `page_followed_ids`

Followed-side sibling of `page_follower_ids/2`: one page of followed object ids for a subject.

# `page_follower_ids`

One page of follower subject ids for an object, paged and ordered in SQL (newest follow
first), keeping `all_subjects_by_object/2` visibility semantics.
Opts: `page:` (default 1), `page_size:` (default 10), plus the usual follow-query opts.

# `query`

Queries follows based on filters and options.

## Parameters

- `filters`: List of filters to apply to the query
- `opts`: Additional query options

## Returns

An Ecto query for follows.

## Examples

    iex> Bonfire.Social.Graph.Follows.query([my: :objects], current_user: user)
    # following

    iex> Bonfire.Social.Graph.Follows.query([my: :followers], current_user: user)
    # followers

# `query_module`

# `reject`

# `requested?`

Checks if a follow request has been made.

## Parameters

- `subject`: The subject (requester)
- `object`: The object (requested)

## Returns

Boolean indicating if a follow request exists.

## Examples

    iex> Bonfire.Social.Graph.Follows.requested?(user, profile)
    true

# `requested_ids`

Which of these objects a subject has asked to follow, as their ids, in one query: the requests `followed_ids/2` leaves out. Ignored ones are included, as asking again would make a new request and notification. No boundary check, as there.

# `schema_module`

# `unfollow`

Unfollows someone or something.

## Parameters

- `user`: The user who wants to unfollow
- `object`: The object to be unfollowed
- `opts`: Additional options

## Returns

`{:ok, _}` from each of its three success paths, or `{:error, _}` when there was neither a follow nor a pending request to undo.

## Examples

    iex> Bonfire.Social.Graph.Follows.unfollow(me, user2)
    {:ok, 1}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
