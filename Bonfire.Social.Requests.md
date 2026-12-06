# `Bonfire.Social.Requests`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/requests.ex#L1)

Handles social requests (e.g. follows requests), including creating, accepting, ignoring, and managing requests.

# `accept`

Accepts a request.

## Examples

    iex> accept(request, opts)
    {:ok, request}

# `accept_and_delete`

# `all_by_object`

Retrieves all requests by object.

## Examples

    iex> all_by_object(user, type, opts)
    [{:ok, request}]

# `all_by_subject`

Retrieves all requests by subject.

## Examples

    iex> all_by_subject(user, type, opts)
    [{:ok, request}]

# `all_objects_by_subject`

Retrieves all request objects by subject.

## Examples

    iex> all_objects_by_subject(user, type, opts)
    [object]

# `all_requested_outboxes`

Retrieves all requested outboxes by user and type.

## Examples

    iex> all_requested_outboxes(user, type, opts)
    [outbox_id]

# `all_subjects_by_object`

Retrieves all subjects by object.

## Examples

    iex> all_subjects_by_object(user, type, opts)
    [subject]

# `answered_topic`

The topic on which the requester's open pages hear that their request to `object` (eg. to follow a person or join a group) was answered. A page showing a control in its pending state listens on it.

# `ap_publish_activity`

# `broadcast_answered`

Tells the requester's open pages that their request to `object` was answered: each `component` there showing `object` gets `assigns` (eg. `%{my_follow: true}`), through `Bonfire.UI.Common.ComponentID`, plus any further `messages` for the page itself.

# `edge`

The edge of a request, whose `table_id` is the only record of what was asked for: the `Follow` table for a follow request, the `:join` verb for a join request, the `:quote` verb for a quote request. Read without a boundary check, so callers decide who may act on it.

## Examples

    iex> edge(request_id)
    %Bonfire.Data.Edges.Edge{table_id: "70110WTHE1EADER1EADER1EADE"}

# `exists?`

Checks if a request exists.

## Examples

    iex> exists?(subject, Follow, object, opts)
    true

# `get`

Retrieves a request by filters.

## Examples

    iex> get(filters, opts)
    {:ok, request}

# `get`

Retrieves a request.

## Examples

    iex> get(subject, Follow, object, opts)
    {:ok, request}

# `get!`

# `get_pending!`

Like `get!/4` with a list of objects, but excluding ignored requests (as `requested?/3` does).

## Examples

    iex> get_pending!(user, join_verb_id, [group_id], skip_boundary_check: true)
    [%Request{}]

# `ignore`

Ignores a request.

## Examples

    iex> ignore(request, opts)
    {:ok, request}

# `list_by_ids`

Returns visible requests by ID in one query, including ignored requests so reviewers can see their previous decision.

# `list_my_requested`

Lists all requests made by the current user.

## Examples

    iex> list_my_requested(opts)
    [{:ok, request}]

# `list_my_requesters`

Lists all requesters for the current user.

## Examples

    iex> list_my_requesters(opts)
    [{:ok, requester}]

# `list_requested`

Lists all requests made by the given user.

## Examples

    iex> list_requested(user, opts)
    [{:ok, request}]

# `list_requesters`

Lists all requesters for the given user.

## Examples

    iex> list_requesters(user, opts)
    [{:ok, requester}]

# `many`

# `query`

Prepares a DB query based on filters and type.

## Examples

    iex> query(filters, type, opts)
    {:ok, query}

# `query_module`

# `request`

Requests to do something, and federates it.

## Examples

    iex> request(subject, Follow, object)
    {:ok, request}

# `requested`

Retrieves a request.

## Examples

    iex> requested(request, current_user: me)
    {:ok, request}

# `requested?`

Checks if a request has been made.

## Examples

    iex> requested?(subject, type, object)
    true

# `review_status`

The decision recorded on a request (as loaded by `list_by_ids/2`): `:approved`, `:declined`, `:pending`, or `nil` when it no longer exists or isn't visible.

# `schema_module`

# `unrequest`

Deletes the subject's requests of this type on the object, with their notifications. Only ever the subject's own rows, so the object can be an id without a boundary-checked fetch.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
