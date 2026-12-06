# `ActivityPub.Federator.Adapter`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/adapter.ex#L1)

Contract for ActivityPub module adapters

# `activity_exists?`

```elixir
@callback activity_exists?(String.t(), String.t(), ActivityPub.Object.t()) :: boolean()
```

Whether the host app already records `actor_ap_id` as having performed a `type` activity on `object_ap_id`, still in effect (eg. `"Announce"`, `"Like"`).

Optional callback, polyfilled as `false`, which simply means no early skip. A host answers only for the types it tracks as a lasting relationship; for anything else, a `Create` say, `false` is the right answer, and the caller decides which types are worth asking about.

"Still in effect" is the part that matters: an activity that was later undone must NOT suppress a genuine repeat, so hosts should answer from current state rather than from the activities they have stored.

Exists so a duplicate can be discarded before it costs anything. Lemmy and its family dual-emit, sending both `Announce{Create{…}}` and a compat `Announce{<object>}` for the same content, with different activity ids and nothing else in common, so the pair is only recognisable by actor plus type plus announced object. Without this the second copy survives until `Boosts.maybe_boost/3`, by which point we have ingested the inner activity, written a second `Announce` row and run two boundary checks.

Answer from LIVE state rather than from stored activities: one that was later undone must NOT suppress a genuine repeat, and `ActivityPub.Object.get_existing_announce/2` cannot tell those apart (it also scans, since `coalesce(data->'object'->>'id', data->>'object')` is unindexed).

# `adapter_handles?`
*optional* 

```elixir
@callback adapter_handles?(term()) :: boolean()
```

Whether the host adapter has a handler registered for the given `query` — a cheap registry lookup
(no fetching). `query` can be a verb/object type string, a `{verb, object_type}` tuple, a
`{:collection, type}` tuple, etc. Lets the lib infer routing without querying members — e.g.
store-backed collections are those *no* adapter handles (`not adapter_handles?({:collection, type})`).

# `base_url`

```elixir
@callback base_url() :: String.t()
```

The base URL of the application serving `ActivityPub.Web.Endpoint`.

# `collection_items`
*optional* 

```elixir
@callback collection_items(ActivityPub.Object.t(), keyword()) :: [binary()] | nil
```

Read API for a collection's membership, returning a list of member **ap_ids (URIs)** (wire format).

`collection` is a Collection `%Object{}`. When the host adapter implements `collection_items/2`
it is used (so an extension that owns the data — e.g. a future Pins — supplies items without
duplication); otherwise it falls back to the lib's `ActivityPub.GenericCollectionStore`.

Note this is distinct from `get_follower_local_ids/2` / `get_following_local_ids/2`, which return
local host *pointer ids* for delivery targeting — a different shape and purpose.

The host adapter's `collection_items/2` only returns a list of items for collections **it** owns (e.g. a Pins extension serving `featured`); for any collection it doesn't own it returns nil, so this **defers per-collection** to the lib's `ActivityPub.GenericCollectionStore` fallback (eg. used by keyPackages). So an adapter implementing this never has to reimplement the store path.

TODO: FEP-6606 — pass query-param filters (type=, maxItems=, after/before) through `opts`.

# `collection_total`
*optional* 

```elixir
@callback collection_total(ActivityPub.Object.t(), keyword()) :: non_neg_integer() | nil
```

`totalItems` companion to `collection_items/2`: the host adapter returns an integer for a
collection it owns, or `nil` to defer to the lib's `GenericCollectionStore.member_count/1`.

# `count_followers`
*optional* 

```elixir
@callback count_followers(ActivityPub.Actor.t(), any()) :: non_neg_integer()
```

Follower count (for collection `totalItems`). Optional callback — polyfilled as
`length(get_follower_local_ids/2)` (adapters SHOULD `COUNT` in SQL).

# `count_following`
*optional* 

```elixir
@callback count_following(ActivityPub.Actor.t(), any()) :: non_neg_integer()
```

Number of actors the given `Actor` follows — see `count_followers/2`.

# `external_followers_for_activity`
*optional* 

```elixir
@callback external_followers_for_activity(List.t(), Map.t()) :: List.t()
```

Compute and return a subset of followers that should receive a specific activity (optional).
Accepts an optional `addressed_pointer_ids` list to exclude already-addressed recipients from lookups.

# `external_followers_for_activity`
*optional* 

```elixir
@callback external_followers_for_activity(List.t(), Map.t(), list()) :: List.t()
```

# `federation_allowed?`
*optional* 

```elixir
@callback federation_allowed?(URI.t() | term(), opts :: keyword()) :: boolean()
```

Checks whether federation with a given URI is allowed.
Called before fetching remote objects/actors to prevent HTTP requests to disallowed hosts.
Subsumes the config-based `SimplePolicy.check_reject/1` check.
Return `true` to allow, `false` to deny.

# `filter_federation_allowed`
*optional* 

```elixir
@callback filter_federation_allowed([term()], opts :: keyword()) :: [term()]
```

Keeps those of `subjects` that `federation_allowed?/2` allows with the same `opts`, eg. the followers a post fans out to.

An adapter can answer for the whole list at once (with one block lookup for all of them rather than one per subject), which matters when a post fans out to hundreds of followers. Without one, each subject is checked with `federation_allowed?/2`.

# `forward_to_followers_of_actors`
*optional* 

```elixir
@callback forward_to_followers_of_actors(ActivityPub.Object.t(), map()) ::
  [ActivityPub.Actor.t()] | :relayed_by_group
```

Whose followers get `received`, a reply to `post` (or an edit or deletion of one), forwarded to them (ActivityPub 7.1.2, see `ActivityPub.Federator.Forwarder`): the local actors (the forward is signed as the first of them, any of whom will do, since a receiver trusts the author's own signature on it), or `:relayed_by_group` when a group of ours relays it already, or `[]` for nothing to forward. Optional: without it, the lib walks `inReplyTo` as far as it holds the posts, and takes their local authors.

# `get_actor_ap_ids_by_ids`
*optional* 

```elixir
@callback get_actor_ap_ids_by_ids([String.t()]) :: [String.t()]
```

Resolve host-app ids to bare actor ap_ids (URIs), in input order (unknown dropped). Collection
pages need only URIs, so adapters SHOULD implement this without building full actors or warming
the actor cache. Optional — polyfilled via `Actor.list_cached/1`, which does both.

# `get_actor_by_ap_id`

```elixir
@callback get_actor_by_ap_id(ActivityPub.Actor.ap_id()) ::
  {:ok, ActivityPub.Actor.t()} | {:error, any()}
```

Fetch an `Actor` by its full ActivityPub ID.

# `get_actor_by_id`

```elixir
@callback get_actor_by_id(String.t()) :: {:ok, ActivityPub.Actor.t()} | {:error, any()}
```

Fetch an `Actor` by its ID in the host application database.

# `get_actor_by_username`

```elixir
@callback get_actor_by_username(ActivityPub.Actor.username()) ::
  {:ok, ActivityPub.Actor.t()} | {:error, any()}
```

Fetch an `Actor` given its preferred username

# `get_actors_by_ids`

```elixir
@callback get_actors_by_ids([String.t()]) :: [ActivityPub.Actor.t()]
```

Batch-fetch `Actor`s by their host-app ids (for `Actor.list_cached/2`, avoiding n+1). Optional
adapter callback — **polyfilled** here to per-id `get_actor_by_id/1` when the host adapter doesn't
implement a batch version (so it always works; adapters override for a true single-query batch).
Returns a list of `%Actor{}` (order/coverage not guaranteed — callers map back by id).

# `get_follower_local_ids`

```elixir
@callback get_follower_local_ids(ActivityPub.Actor.t(), boolean()) :: [
  ActivityPub.Actor.id()
]
```

Get the host application IDs for all `Actor`s following the given `Actor`.

# `get_follower_local_ids`
*optional* 

```elixir
@callback get_follower_local_ids(ActivityPub.Actor.t(), any(), Keyword.t()) :: [
  ActivityPub.Actor.id()
]
```

Paged variant of `get_follower_local_ids/2` (`opts`: `page:`, `page_size:`), so serving one page
never materialises the whole list. Optional callback — polyfilled by slicing (adapters SHOULD
page in SQL).

# `get_following_local_ids`

```elixir
@callback get_following_local_ids(ActivityPub.Actor.t(), boolean()) :: [
  ActivityPub.Actor.id()
]
```

Get the host application IDs for all `Actor`s that the given `Actor` is following.

# `get_following_local_ids`
*optional* 

```elixir
@callback get_following_local_ids(ActivityPub.Actor.t(), any(), Keyword.t()) :: [
  ActivityPub.Actor.id()
]
```

Paged variant of `get_following_local_ids/2` — see `get_follower_local_ids/3`.

# `get_locale`

```elixir
@callback get_locale() :: String.t()
```

Get the default locale of the host application.

# `get_multi_tenant_context`
*optional* 

```elixir
@callback get_multi_tenant_context() :: map()
```

Captures multi-tenancy context from the current process for propagation into other processes (e.g. Cachex workers, Oban jobs).
Returns an opaque map that can be passed to `set_multi_tenant_context/1`.

# `get_or_create_service_actor`

```elixir
@callback get_or_create_service_actor() :: ActivityPub.Actor.t() | nil
```

Creates an internal service actor by username, if missing.

Done, was: TODO: make the application actor discoverable with https://codeberg.org/fediverse/fep/src/branch/main/fep/d556/fep-d556.md and https://codeberg.org/fediverse/fep/src/branch/main/fep/2677/fep-2677.md

Discovery is now through FEP-d556 WebFinger (`ActivityPub.Federator.WebFinger`, `webfinger.ex:81` and `:176`) and the FEP-2677 application actor link in nodeinfo (`ActivityPub.Instances`, `instances.ex:265`).

# `get_redirect_url`

```elixir
@callback get_redirect_url(ActivityPub.Actor.username() | Map.t()) :: String.t()
```

Gets local url of an AP object to redirect in browser. Can take pointer id or an actor username.

# `handle_activity`

```elixir
@callback handle_activity(ActivityPub.Object.t()) :: :ok | {:ok, any()} | {:error, any()}
```

Passes data to be handled by the host application

# `handle_activity`
*optional* 

```elixir
@callback handle_activity(ActivityPub.Object.t(), keyword()) ::
  :ok | {:ok, any()} | {:error, any()}
```

As `handle_activity/1`, with the options of the delivery (eg. `data_received:`, the activity as it reached our inbox). Optional: an adapter without it gets `handle_activity/1`.

# `handle_remote_collection`
*optional* 

```elixir
@callback handle_remote_collection(map(), list()) :: any()
```

A collection of another instance that we fetched for the host to apply, eg. a group's members (see `ActivityPub.Federator.Workers.RemoteFetcherWorker`, op `fetch_collection`). `collection` is a map of its `:id`, `:type` (as the caller named it), `:owner` (the AP id of whoever the collection belongs to) and `:user_id` (the local user it was read as), and `items` is what it lists, as it lists it. The host routes it by type to whoever claims that type. Optional callback, polyfilled as `{:ok, :ignored}`.

# `items_listed?`
*optional* 

```elixir
@callback items_listed?(
  ActivityPub.Object.t() | ActivityPub.Actor.t(),
  binary(),
  ActivityPub.Actor.t() | nil
) :: boolean()
```

Whether to serve the items of a collection, or only how many there are (`totalItems`).

`subject` is a Collection `%Object{}`, or the `%Actor{}` whose `followers` are asked for, `kind` is the collection type (`"members"`, `"followers"`, ...), and `requester` is the `%Actor{}` that signed the request, or `nil` for an unsigned one: a host may list to some requesters only (a group's members to its members). Optional callback, polyfilled as `true`: a host answers `false` for a collection whose list it does not want to publish to that requester, such as the roster of a group. See `ActivityPub.Web.Collections.collection/2` (`:listed?`).

# `maybe_create_remote_actor`

```elixir
@callback maybe_create_remote_actor(ActivityPub.Actor.t()) :: :ok
```

# `maybe_publish_object`

```elixir
@callback maybe_publish_object(String.t(), Keyword.t()) :: {:ok, any()} | {:error, any()}
```

# `require_signed_fetch?`
*optional* 

```elixir
@callback require_signed_fetch?() :: boolean()
```

Whether the host requires every fetch of our objects to be signed, whatever `:reject_unsigned` says. Optional callback, polyfilled as `false`: Bonfire answers `true` in archipelago (allowlist-only) mode, where the signature is the only way to tell whether the asker is on the allowlist. See `ActivityPub.Config.reject_unsigned?/0`.

# `set_multi_tenant_context`
*optional* 

```elixir
@callback set_multi_tenant_context(term()) :: any()
```

Restores multi-tenancy context (captured by `get_multi_tenant_context/0`) into the current process.

# `update_local_actor`

```elixir
@callback update_local_actor(ActivityPub.Actor.t(), Map.t()) ::
  {:ok, ActivityPub.Actor.t()} | {:error, any()}
```

Commit new fields to the host application database for the given `Actor`.

`%{keys: pem, keep_stored_keys: true}` is a new key for an actor that had none: save it only if the actor still has no key, in one statement, and return the actor with the key then stored, so that requests making a key at once all keep the first one saved. An adapter that doesn't do so saves it as any other update.

`%{keys: pem, expect_stored_keys: old_pem}` is more keys for an actor that has some (an ML-DSA key added after its RSA key): save it only if the keys stored are still `old_pem`, in one statement, and return the actor with the keys then stored, so that requests adding a key at once don't replace each other's. An adapter that doesn't do so saves it as any other update.

# `update_remote_actor`

```elixir
@callback update_remote_actor(ActivityPub.Object.t()) :: :ok | {:error, any()}
```

# `activity_exists?`

# `adapter`

# `adapter_handles?`

# `base_url`

# `call_or`

Run function from adapter if defined, otherwise return fallback value

# `collection_items`

# `collection_total`

# `count_followers`

# `count_following`

# `external_followers_for_activity`

# `federate_actor?`

Whether this (local or remote) actor has federation enabled and/or is blocked on this instance

actor: the actor to check (eg. Alice)
direction: :in or :out - whether we're dealing with incoming federation or outgoing (optional)
by_actor: optionally another actor (eg. if Alice is sending something to Bob, this would be Bob) 

# `federation_allowed?`

# `filter_federation_allowed`

# `forward_to_followers_of_actors`

# `get_actor_ap_ids_by_ids`

# `get_actor_by_ap_id`

# `get_actor_by_id`

# `get_actor_by_username`

# `get_actors_by_ids`

# `get_follower_local_ids`

# `get_follower_local_ids`

# `get_following_local_ids`

# `get_following_local_ids`

# `get_locale`

# `get_multi_tenant_context`

# `get_or_create_service_actor`

# `get_redirect_url`

# `handle_activity`

# `handle_remote_collection`

# `items_listed?`

# `maybe_create_remote_actor`

# `maybe_handle_activity`

# `maybe_publish_object`

# `require_signed_fetch?`

# `set_multi_tenant_context`

# `transform_outgoing`

# `update_local_actor`

# `update_remote_actor`

# `update_remote_actor`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
