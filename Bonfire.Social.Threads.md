# `Bonfire.Social.Threads`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/threads.ex#L1)

Handle mutating and querying discussion threads and replies.

Provides functionality for managing threaded discussions, including creating replies, querying threads, and handling participants.

It is the context module for `Bonfire.Data.Social.Replied` which contains these fields:
- id: object
- reply_to: what object or activity are we replying to
- thread: what discussion thread we're in, if any (usually same as the ID of the original object that started the thread)
- direct_replies_count: number of direct replies to this object (automatically counted and updated)
- nested_replies_count: number of nested replies to this object and any replies to it (automatically aggregated, counted and updated)
- total_replies_count: direct replies + nested replies (automatically summed)
- path: breadcrumbs leading from the `reply_to` all the way to the original object that started the thread. Powered by `EctoMaterializedPath`.

# `adopt_orphaned_replies`

Moves the replies that reached us before `parent` under it, now that it has arrived.

A federated reply whose parent we could not fetch starts a thread of its own (see `cast_replied/3`). Once the parent arrives (its `ap_object` is linked to it), each such reply, found by its AP `inReplyTo`, becomes a reply to `parent` in `parent`'s thread, and the replies under it move along. The `Replied` trigger recounts the replies as the rows move. A reply whose author may not reply to `parent` stays a thread of its own, as it would have if the two had arrived in order.

Returns `{:ok, ids}` of the replies moved.

# `ap_prepare`

Prepares a thread or reply for federation with ActivityPub.

## Parameters

- `object_or_thread_or_reply_to_id`: The object, thread, or reply ID
- `key`: The key to use for preparation (`:thread_id` or `:reply_to_id`, default is `:thread_id`)

Limitations: when the AP row of a remote object was pruned, the id is found from the object we hold (its `Peered` canonical URI), at the cost of loading it. It returns nil for an id that is not held, and for a local object that never federated.

## Examples

    iex> ap_prepare("thread_123")
    "https://example.com/ap/objects/thread_123"

# `ap_prepare_context_and_reply_to`

The AP ids of the thread (`context`) and of what an outgoing object replies to (`reply_to`), as `{context, reply_to}`.

Works for any object type with a `replied` (preloaded, or loaded here when missing), so each type federating a reply calls this rather than working it out itself.

# `ap_receive_comments_enabled`

Applies an incoming object's `commentsEnabled`, which is how the threadiverse states a thread's reply status ON THE OBJECT, where a `Lock` activity states a change to it. Both mean the same thing locally, so both end in the same `:lock` block, and reading the field is what makes an already-closed thread arrive closed (a backfill, or a first fetch of an old thread).

No authority check belongs here, and the asymmetry with `Lock` is the point: a `Lock` is one actor's claim about someone else's object, while this is the object's own origin describing the object, which ingest containment has already checked.

Called from the type-agnostic ingest seam (`Bonfire.Federate.ActivityPub.Incoming`), not from each context module, because this is a property of any threaded object rather than of posts: a `Post`, an `Article`, a poll `Question`, and the `Media` that a threadiverse LINK post becomes (most of what Lemmy federates) all reach it the same way.

Takes the created object or its id, since context modules do not all return the same struct.

# `ap_receive_reply_to`

What an incoming AP object replies to, as `{reply_to_ap_object, thread_under_id}`, for any object type.

`reply_to_ap_object` is what we hold of it (or nil). `thread_under_id` is the id to thread the new object under: the pointer of that, or a placeholder for it when it can't be fetched, which the real object fills when it arrives (nil when it replies to nothing). Whether the new object is a message still goes by what we actually hold, so callers deciding that use `reply_to_ap_object`.

# `arrange_replies`

Arranges replies.

TODOC: how is it different than `arrange_replies_tree/2`?

## Parameters

- `replies`: List of replies
- `opts`: Arrangement options

## Examples

    iex> arrange_replies([%{id: "1"}, %{id: "2", path: ["1"]}])
    %{"1" => %{id: "1", children: %{"2" => %{id: "2", path: ["1"]}}}}

# `arrange_replies_tree`

Arranges replies into a tree structure.

Powered by https://github.com/bonfire-networks/ecto_materialized_path

## Parameters

- `replies`: List of replies
- `opts`: Arrangement options

## Examples

    iex> arrange_replies_tree([%{id: "1"}, %{id: "2", reply_to_id: "1"}])
    %{"1" => %{id: "1", direct_replies: [%{id: "2", reply_to_id: "1"}]}}

# `attach_last_replies`

Attaches each thread's latest reply to its `%{activity: …}` edge, as `last_reply: %{id: reply_id, subject: replier}`, and the whole thread's `thread_reply_count`, since an edge whose object is a reply only knows the replies under it.

`last_reply` is the latest the current user may see, or nil when that is the edge's own object. The count includes replies hidden from them, as elsewhere.

# `base_query`

# `cast`

Casts a changeset with reply_to and threading info.

If it's not a reply or the user is not permitted to reply to the thing, a new thread will be created.

## Parameters

- `changeset`: The changeset to be updated
- `attrs`: Attributes for the reply
- `user`: The user creating the reply
- `_preset_or_custom_boundary`: Boundary setting (currently unused)

## Examples

    iex> cast(changeset, %{reply_to_id: "123"}, user, nil)
    %Ecto.Changeset{}

# `changeset`

# `compute_include_path_ids`

# `count_participants`

Counts participants in a thread.

## Parameters

- `thread_id`: The ID of the thread
- `opts`: Additional options, should contain `current_user` to check for permission

## Examples

    iex> count_participants("thread_123")
    5

# `count_replies`

Returns the stored total number of direct and nested replies for a thread, or a map of them by thread ID for a list.

# `create_parent_replied`

Creates a parent replied record within a changeset.

## Parameters

- `changeset` or `object`: The changeset to update
- `replied`: The replied struct
- `replied_attrs`: Attributes for the replied record

## Examples

    iex> create_parent_replied(changeset, %Replied{}, %{id: "789", thread_id: "456"})
    %Ecto.Changeset{}

# `determine_thread_path`

# `distinct_by_thread`

Keeps one entry per thread in an activity query (needs the `:activity` binding): the thread root's own entry when the root is in the query, otherwise the earliest entry, so a thread whose root predates the feed (e.g. a discussion older than the group it was later continued in) is represented by its first reply. Order the result with `order_by_latest_activity/1`, usually after wrapping it in a subquery.

# `fetch_thread_id`

# `filter`

Filters query results for threads.

## Examples

    iex> filter(:in_thread, "thread_123", query)
    %Ecto.Query{}

    iex> filter(:distinct, :threads, query)

# `find_reply_to`

Finds the object being replied to.

## Parameters

- `attrs`: Attributes containing reply information
- `user`: The user attempting to reply

## Returns

- `{:ok, reply}` if the reply object is found and the user has permission
- `{:error, reason}` otherwise, where reason may be `:not_found` or `:not_permitted`

## Examples

    iex> find_reply_to(%{reply_to_id: "123"}, user)
    {:ok, %{id: "123", ...}}

# `find_thread`

Finds the thread for a reply.

## Parameters

- `attrs`: Attributes containing thread information
- `user`: The user attempting to access the thread

## Examples

    iex> find_thread(%{thread_id: "456"}, user)
    {:ok, %{id: "456", ...}}

# `ids_in_same_thread`

The ids of everything in the thread that a post or message belongs to, itself included. Does not check boundaries, so only use it to narrow down something the user may already access.

# `init_parent_replied`

Initializes a parent replied record.

## Parameters

- `replied_attrs`: Attributes for the replied record

## Examples

    iex> init_parent_replied(%{id: "789", thread_id: "456"})
    {:ok, %Replied{}}

# `latest_activity_pagination_opts`

Keyset pagination opts matching `order_by_latest_activity/1`: by the thread's latest activity, then the entry's own id as tie-breaker. The cursor uses the same key as the ORDER BY so the next page continues where this one ended, including when an old thread holds the newest activity.

# `list_flat_replies`

# `list_nested_replies`

Paginates replies directly, rather than selecting branches first. Readable ancestors are fetched separately and may increase the returned page size; continuation cursors still refer to the original reply query.

# `list_participants`

Lists participants of a thread or individual object.

## Parameters

- `activity_or_object`: The activity or object to list participants for
- `thread_or_object_id`: Optional thread or object ID
- `opts`: Additional options

## Examples

    iex> list_participants(activity, "thread_123", limit: 10)
    [%{id: "user1", ...}, %{id: "user2", ...}]

# `list_participants_for_threads`

Batch-loads participants for multiple threads in a single query,
returning a map of `%{thread_id => [participant_subjects]}`.

# `list_replies`

Lists replies in a thread.

## Parameters

- `thread`: The thread or thread ID
- `opts`: Additional options

## Examples

    iex> list_replies("thread_123", limit: 10)
    %{edges: [%{id: "reply1", ...}, %{id: "reply2", ...}]}

# `list_trending`

The most-replied discussions of the last few days (`:trending_discussions` feed preset), for the "Top discussions" widget. Cached per limit for 1h, once for guests and once for everyone signed in, each loaded as that circle (`Bonfire.Boundaries.Circles.query_as_circle/1`) rather than as one user, so nobody's restricted discussions reach anyone else; the widget then drops what each viewer may not see, eg. from someone they blocked. The key is built once by `trending_cache_key/2` so the load and any reset always agree. Pass the standard `:cache` opt (`cache: :refresh` busts + recomputes — what the widget's refresh button calls).

# `mark_all_seen`

Marks all unseen replies as seen.

## Parameters

- `filters`: Filter criteria
- `opts`: Additional options

## Examples

    iex> mark_all_seen([thread_id: "123"], current_user: user)
    {:ok, [%{id: "reply1"}, %{id: "reply2"}]}

# `maybe_publish_in`

Where an object should be published: the group the caller named, or the one its thread is already in.

A group only shows an object once the GROUP boosts it, and `Bonfire.Tag.Acts.Tag` decides what to boost into. Arranging that used to be the composer's job alone, so anything created through the Mastodon API, through GraphQL, or arriving over ActivityPub never reached the group it belonged to. The Tag act asks this instead, which covers every object type that runs it rather than each epic separately.

**Not only for replies.** A caller publishing straight into a group passes `publish_in` and nothing is looked up — the composer holds the group in its assigns for free, so it should say so rather than make us re-derive it. Deriving from the thread is the fallback, for callers that know only what they are replying to.

⚠️ **Only from a reply target the epic ACCEPTED**: `assigns[:reply_to]`, which `Bonfire.Social.Acts.Threaded` sets after resolving and boundary-checking it, or the `changes.replied` it wrote on the changeset. Deliberately NOT the caller's raw `attrs.reply_to_id`: `Threaded` leaves those assigns unset when it refuses a target (unreadable, or replying not permitted), and taking the id anyway would derive a group from a thread this author was just refused entry to.

A happy consequence: whoever accepted the reply already holds the object, so it is passed in and nothing is fetched here. Returns `{:ok, object_or_nil, group_or_nil}`, passing the lookup's answer through, so on the rare path that does load something the object comes back rather than being dropped.

# `maybe_with_pins`

# `nomad`

Runs `action` as the `current_user` in `opts` through `Bonfire.Federate.ActivityPub.Nomad`: `:thread_contains?` as `thread_contains?/3` does, for the posts we hold at the two URIs (never fetched: what we never received is in no thread of ours), or through the Mastodon API of a user from elsewhere with a token for it (`mastodon_api_token`).

# `order_by_latest_activity`

Orders a query of one entry per thread (see `distinct_by_thread/1`) by each thread's latest activity, newest first, and selects that sort key onto Pointer rows so `latest_activity_pagination_opts/0` can build the cursor from it.

# `participants_names`

Joins participant display names with ` & ` (used for thread titles and search).

# `permalink`

Where a post is shown within its thread, as feeds link it: `/discussion/<thread id>/reply/<level>/<id>` for a reply, the level being how many posts are above it, and the post's own page for the start of a thread or anything not in one.

`replied` is the post's thread info, when it is loaded somewhere other than on the post (on its activity, say).

# `place_placeholder`

Where a placeholder (`placeholder/1`) stands in its thread: under the thread's opener when we hold it, as the post it stands for is somewhere below it, otherwise as the opener of a thread of its own. Its own parent isn't known, so it is no one's reply.

# `placeholder_filled`

A placeholder's post has arrived, created under its id (`Bonfire.Federate.ActivityPub.Incoming`): the replies that were waiting under it already point at it, so only what depends on where the post itself landed is put right. Its reply counts, as its `Replied` is new, and the `thread_id` and `path` of everything under it, which follow where it landed rather than where its placeholder stood. Then whoever has the thread open is told (`Bonfire.Social.LivePush.placeholder_filled/2`).

# `prepare_replies_tree`

# `query`

Builds a query for thread replies.

## Parameters

- `filter`: Filter criteria (e.g., `[thread_id: "123"]`)
- `opts`: Additional query options

## Examples

    iex> query([thread_id: "123"], preload: [:posts])
    %Ecto.Query{}

# `query_creator_ids_in_reply_path`

A query of the ids of the creators of `post` and of every post up its thread (its `Replied.path`). Not boundarised: for a caller that composes it.

# `query_maybe_time_limit_by_latest_activity`

Thread-aware time window: keeps entries whose thread has activity within the last `time_limit` days, counting its latest reply and the entry itself (a fresh boost of an old object counts), so an old thread with recent replies stays in. A `time_limit` of 0 or nil applies no window.

# `query_module`

# `read`

Reads a thread by its ID.

## Parameters

- `object_id`: The ID of the object to read
- `opts`: should contain `current_user` to check for read permissions

## Returns

- `{:ok, object}` if the object is found and readable
- `{:error, reason}` otherwise

## Examples

    iex> read("123", current_user: me)
    {:ok, %{id: "123", ...}}

# `reply_counts_per_subject`

Returns a map of `%{subject_id => reply_count}` for all participants in a thread.

# `reply_to_ap_id`

The AP id of what an incoming object replies to, if anything.

# `reply_to_ap_object`

# `rescue_orphaned_replies`

Adds stub parent nodes for replies whose parent is missing from `replies`. Callers must resolve readable ancestors first (as the reply listing functions do); absence from an arbitrary page does not imply deletion or denied access.

`Replied.arrange/2` only attaches a node under a parent present in the list (matched on the last `path` element at the next depth level). Stubs preserve the ancestry instead of relying on its fallback that appends unattached replies at the top level. Pagination belongs in the query: a second cap here would count stubs and discard fetched replies without a usable continuation cursor.

Stubs are plain maps flagged with `stub: true` (rather than `%Replied{}` structs, which could be confused with real rows) so the UI can render an "unavailable" placeholder while keeping orphans attached at their real depth.

`root_id` is the id the replies were queried under — the thread root, or a mid-thread comment when loading a branch's deeper replies. Ancestors at or above the query root are absent *by design* (they're rendered elsewhere or already on the page), so the upward walk stops there; without it, loading a subtree would wrap every result in bogus "unavailable" stubs for its own ancestors. The thread root (the only element of a depth-1 `path`) is likewise never stubbed.

## Examples

    iex> rescue_orphaned_replies([%{id: "b", path: ["thread", "a"]}], "thread")
    [%{id: "a", path: ["thread"], stub: true}, %{id: "b", path: ["thread", "a"]}]

    iex> rescue_orphaned_replies([%{id: "a", path: ["thread"]}, %{id: "b", path: ["thread", "a"]}], "thread")
    [%{id: "a", path: ["thread"]}, %{id: "b", path: ["thread", "a"]}]

    # a whole chain of missing ancestors is reconstructed (down to depth 1)
    iex> rescue_orphaned_replies([%{id: "c", path: ["thread", "a", "b"]}], "thread") |> length()
    3

    # but ancestors of the queried root are not stubbed when loading a branch's subtree
    iex> rescue_orphaned_replies([%{id: "c", path: ["thread", "a", "b"]}], "b")
    [%{id: "c", path: ["thread", "a", "b"]}]

# `schema_module`

# `thread_ancestors_path`

# `thread_contains?`

Whether `reply` is in the thread of `post`: a reply to it, in the thread it opens, or anywhere below it (its `Replied.path`). One `exists?` query, not boundarised.

# `trending_cache_key`

Cache key for `list_trending/3`, the same for everyone signed in, and another for guests. Used by both the loader and any reset, so they can't drift.

# `unplace_placeholder`

Takes away where a placeholder stood (`place_placeholder/2`), before the post it stands for is created under its id with a `Replied` of its own. The replies under it keep pointing at it.

# `unseen_count`

Counts unseen replies.

## Parameters

- `filters`: Filter criteria
- `opts`: Additional options

## Examples

    iex> unseen_count([thread_id: "123"], current_user: user)
    5

# `unseen_query`

Builds a query for unseen replies.

## Parameters

- `filters`: Filter criteria
- `opts`: Additional query options

## Returns

- `{:ok, query}` if the query can be built
- `{:error, reason}` otherwise

## Examples

    iex> unseen_query([thread_id: "123"], current_user: user)
    {:ok, %Ecto.Query{}}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
