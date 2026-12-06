# `ActivityPub.Actor`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/actor.ex#L1)

An ActivityPub Actor type and functions for dealing with actors.

See [4. Actors](https://www.w3.org/TR/activitypub/#actors) in the
ActivityPub specification for more information on Actors.

# `ap_id`

```elixir
@type ap_id() :: String.t()
```

The ActivityPub ID of an object, which must be a publicly-dereferencable URI,
or `nil` if the object is anonymous.

Note that since the URI must be publicly-dereferencable,
you should set this value to `ActivityPub.Federator.Adapter.base_url() <> ~p"/pub/actors/#{username}"`.
This path is defined in `ActivityPub.Web.Endpoint` and serves data provided
by the functions in `ActivityPub.Federator.Adapter`.

See section [3.1 Object Identifiers](https://www.w3.org/TR/activitypub/#obj-id)
in the ActivityPub spec for more information on the format.

## Examples

    "https://kenzoishii.example.com/"

    "http://localhost:4000/pub/actors/rosa"

# `id`

```elixir
@type id() :: String.t()
```

Your app's internal ID for an `Actor`.

## Examples

    "c1688a22-4e9c-42d7-935b-1f17e1d0cf58"

    "1234"

# `pointer`

```elixir
@type pointer() :: String.t()
```

An association (by default a `Needle.Pointer`) that references an `Actor`.

Pointers consist of a table ID, referencing a database table,
and a pointer ID, referencing a row in that table.
Table and pointer IDs are both `Pointers.ULID` strings, which is UUID-like.

# `pointer_id`

```elixir
@type pointer_id() :: String.t()
```

A ULID ID (eg. using the `Needle.ULID`library) that links an `Actor` to its object in the app's database.

# `t`

```elixir
@type t() :: %ActivityPub.Actor{
  ap_id: ap_id() | nil,
  data: map(),
  deactivated: boolean() | nil,
  id: id() | nil,
  keys: binary() | nil,
  local: boolean() | nil,
  pointer: pointer() | nil,
  pointer_id: pointer_id() | nil,
  updated_at: DateTime.t() | NaiveDateTime.t() | nil,
  username: username() | nil
}
```

An ActivityPub Actor.

# `username`

```elixir
@type username() :: String.t()
```

An `Actor`'s user name, used as part of its ActivityPub ID.

## Examples

    "alyssa"

    "ben"

# `actor?`

# `actor_url`

# `also_known_as?`

# `check_actor_is_active`

# `create_or_update_actor_from_object`

# `deactivate`

# `delete`

# `do_set_cache`

# `fetch_by_username`

Fetches a remote actor by username in `username@domain.tld` format

# `follower_ap_ids`

One page of follower URIs, without counting.

The collection renderer asks for the page and the count separately, since the count is cached and the page is not; `followers_page/4` remains for callers that want both at once.

# `followers_page`

`{ap_ids, total}` for one page of followers, resolving only that page (for the collection view).
`get_followers/2` remains the full-struct path used by delivery.

# `following_ap_ids`

Following-side sibling of `follower_ap_ids/4`.

# `following_page`

Following-side sibling of `followers_page/4`.

# `format_remote_actor`

# `format_username`

# `format_username`

# `get_cached`

Fetches an actor given its AP ID / URI, or username@domain, or by a pointer id 

Remote actors are just checked if they exist in AP or adapter's database and are NOT fetched remotely if they don't.

Remote actors are also automatically updated every X hours (defaults to 24h).

# `get_cached!`

# `get_cached_or_fetch`

Tries to get a local or cache actor, or fetches it given its AP ID / URI, or username@domain, or by a pointer id.

Remote actors are first checked if they exist in in AP or adapter's database and ARE fetched remotely if they don't.

Remote actors are also automatically updated every X hours (defaults to 24h).

# `get_external_followers`

# `get_followers`

# `get_followings`

# `get_non_cached`

# `invalidate_cache`

# `list_cached`

Batched sibling of `get_cached/1` (avoids n+1): resolves many actor refs in one pass — **remote**
actors via a single `ap_object` query, **local** actors via the Adapter's batch `get_actors_by_ids/1`
— caching each as `%Actor{}` and returning in input order (missing dropped unless `opts[:keep_nil]`).
Primarily used with pointer-id refs (followers/following/recipients).

# `moved_to?`

Returns true if the origin actor's `movedTo` points to the given target AP ID.

# `reactivate`

# `save_actor_tombstone`

# `set_cache`

# `swap_or_create_actor_tombstone`

# `undo_tombstone`

Turns a local actor's tombstone back into the actor, when what it marked is restored (eg. an archived group unarchived): removes the stored tombstone and clears the caches, so lookups reach the adapter's live actor again. Lookups by pointer read a stored object before the adapter (`get/1`), so a leftover tombstone would keep answering for a restored actor.

# `update_actor`

Updates an existing actor struct by its AP ID.

# `valid_move_chain?`

Returns true if there is a validated transitive migration chain from `origin_ap_id` to
`target_ap_id` using only cached actor data.

Each hop requires two-sided consent: the previous actor's `movedTo` must point forward,
and the next actor's `alsoKnownAs` must include the previous actor (consent from the
receiving side). Depth-limited to 5 hops to prevent loops.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
