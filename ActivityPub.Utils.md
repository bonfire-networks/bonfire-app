# `ActivityPub.Utils`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/utils.ex#L1)

Misc functions used for federation

# `activitypub_object_headers`

# `adapter_fallback`

# `any_in_collections?`

```elixir
@spec any_in_collections?(any(), any()) :: boolean()
```

Checks if any of the given labels exist in any of the given collections.
Supports both single values and lists for labels and collections.

# `ap_base_url`

# `ap_cache_key`

Generates a consistent cache key for ActivityPub cache buckets.

## Examples

    iex> ActivityPub.Utils.ap_cache_key(:pointer, "01K62V27CP9Z5B0AP231QSY199")
    "abc123:pointer:01K62V27CP9Z5B0AP231QSY199"

# `ap_id`

# `ap_id!`

# `ap_uri`

Normalise a subject (URI, ap_id string, or actor/object) to a `%URI{}`, or `nil` if undeterminable.

# `arrival`

How a document being stored reached us, for `published_at/2`, from the options its handling carries and the row's own `authenticated` value: `:ours`, `:fetched` from its origin (`already_fetched:`) or vouched for by its author's own proof or LD signature (its date is then the author's word, as good as its origin's), else `:delivered`.

# `ascii_host`

Converts an internationalized host (optionally with a port) to its IDNA A-label form, which is what DNS, HTTP and `acct:` URIs need (W3C SocialCG ActivityPub and WebFinger report, 3.1). ASCII hosts are returned unchanged, and so is an invalid host, with a warning.

    iex> ActivityPub.Utils.ascii_host("bücher.local")
    "xn--bcher-kva.local"

    iex> ActivityPub.Utils.ascii_host("你好.local:4000")
    "xn--6qq79v.local:4000"

    iex> ActivityPub.Utils.ascii_host("mocked.local")
    "mocked.local"

# `authority`

Returns host:port for non-standard ports, bare host otherwise.

# `base_url`

Builds a base URL (scheme://host[:port]) from a URI, omitting standard ports.

# `cache_clear`

# `cache_enabled?`

Whether the AP caches are live. They're bypassed by default in the test env (Ecto sandbox / ExUnit
workaround); a test opts in via `Process.put(:activity_pub_enable_cache, true)`. We resolve the flag
via `ProcessTree` (walking `$callers`/`$ancestors`) so it also reaches inline/in-process federation
and Oban-drained jobs spawned under the opted-in test process.

# `cache_running?`

Whether the Cachex `cache` exists. Mix tasks (eg. `mix changelog`) make HTTP requests without starting the application, and Cachex raises on a cache that isn't running.

# `cache_ttl_from_published`

Calculates a TTL (in seconds) for caching based on the published date of an object.
If the published date is in the future, returns the number of seconds until then (plus a small buffer).
Otherwise, returns the default TTL (nil).

## Examples

    iex> ActivityPub.Utils.cache_ttl_from_published(%{"published" => DateTime.to_iso8601(DateTime.add(DateTime.utc_now(), 10))})
    10..15
    
    iex> ActivityPub.Utils.cache_ttl_from_published(%{"published" => DateTime.to_iso8601(DateTime.add(DateTime.utc_now(), -10))})
    nil

# `cached_page_count`

A briefly cached `totalItems`, shared by every collection that publishes one.

These run on PUBLIC endpoints that backfilling instances and crawlers hit, over queries that have been slow in production (a `COUNT` on a `published` fragment, or an adapter polyfill that materialises a whole follower list to take its length). Every consumer of the number tolerates a minute of staleness.

# `cachex_fetch`

# `classify_ref`

Classify a `ref` into `{kind, normalised_id}` for cache/query dispatch: `:pointer` (ULID/UID) |
`:ap_id` (URI) | `:id` (uuid) | `:username`, or `{nil, nil}` if unresolvable. Accepts a binary id
**or** a struct/map — the matched field tells us the kind directly (no re-classification), like
`get_cached/1`. Shared by `get_cached/1` and `list_with_cache/4` so they never drift.

# `collection_ap_id`

The stable, dereferenceable id for a collection: `{base}/collections/{type}/{uuid}`. A neutral URL
helper — used for both store-backed (e.g. keyPackages) and adapter/extension-owned (e.g. featured)
collections. `type` lets serving dispatch by pure path-parse; `uuid` identifies *which* collection
(the owner actor's id for singleton-per-actor collections, or the collection's own id otherwise).

# `current_actor_from_opts`

The actor a request is made as: the `current_actor` the caller gave (`{:ok, actor}`), else the first local user or actor among those it passed for the checks (`:current_user`, `:by_actor`, `:user_id`, `:user_ids`), else the first local actor a delivered activity is addressed to (`:addressed_to`, see `local_addressees/1`), as `{:ok, actor}`. `nil` when it passed none, or none is local, and the service actor then acts. The remote server learns which of our users made the request.

# `delivered_to`

Whom a delivered activity is for, in the order `current_actor_from_opts/1` tries them to sign what the activity leads us to fetch: the owner of the inbox it was delivered to (its id, or `"@username"`), then the local actors it is addressed to (`local_addressees/1`), then, for an activity addressed to its sender's followers and not to the public, one of our actors who follows the sender (`%{"follower_of" => sender}`, found only when it is reached). Each entry survives a job's JSON args.

Cost: for an activity not addressed to the public, one cached lookup of its sender, to know its followers collection.

# `derived_id`

An id for a document of `owner_id`'s that has none: on the owner's host rather than ours (FEP-fe34: an id belongs to its actor's origin), and the same for the same document, so a redelivery finds it again.

# `do_ap_cache_key`

# `error_json`

# `format_date`

Format according to RFC 1123, which is the standard for HTTP dates. Example: `Mon, 15 Apr 2025 14:30:15 GMT`

# `generate_id`

# `generate_object_id`

# `get_with_cache`

# `has_as_public?`

# `hash`

# `is_uid?`

# `is_ulid?`

# `is_uuid?`

Takes a string and returns true if it is a valid UUID (Universally Unique Identifier)

# `json_with_cache`

# `list_with_cache`

Batched, cache-aware sibling of `get_with_cache/5`: resolves many `refs` with **one query per
kind** for the cache misses (no N+1), populating the cache the same way `get_with_cache` does, and
returning results **in input order** (missing dropped unless `opts[:keep_nil]`).

`funs` carries the schema specifics; sensible defaults are used for any `ap_object`-backed schema,
so a caller usually only passes `%{query_module: MySchema}`:
- `query_module` — its `query/1` accepts `[{:ap_id|:pointer_id|:id|:username, value_or_list}]`
- `classify.(ref) -> {kind, id}` — default `classify_ref/1`
- `fetch.(kind, ids) -> [row]` — default: `query_module.query([{query_key(kind), ids}])` loaded by `query_module.many/1` when it has one, else `repo().all/1`
- `kind_key.(kind, row) -> id` — default keys a row back by its `:ap_id`/`:pointer`/`:id`/`:username`
- `cache_keys.(row) -> [cache_key]` — default: the `id`/`ap_id`/`pointer` alias keys (mirrors `set_cache`)

# `local_actor_for`

`{:ok, actor}` for a local actor given as the actor, its AP id, or a user (or its id), else `nil`.

# `local_addressees`

The ids on this instance that an activity is addressed to (`to`, then `cc`, `bto`, `bcc` and `audience`), for `current_actor_from_opts/1` to find the local actor who signs what the activity leads us to fetch, so the origin serves what it shows that actor. Nothing is looked up here: ids on other hosts, the public collection and our actors' own collections are dropped by their text, and an actor is only looked up when a fetch is signed.

Limitations: a sender chooses whom it addresses, so it chooses which of our users a fetch is signed as, and the server fetched from (which may not be the sender's) learns that user's id. A group of ours named there can be the signer.

# `make_date`

# `make_json_ld_context_list`

# `make_json_ld_header`

# `maybe_advertise_accept_signature`

Adds `Accept-Signature` response header to advertise RFC 9421 support,
but skips it if the client already sent an RFC 9421 signature.

# `maybe_put`

conditionally update a map

# `maybe_to_atom`

# `maybe_to_string`

Handles multiple cases where the input value is of a different type (atom, list, tuple, etc.) and returns a string representation of it.

## Examples
    iex> maybe_to_string(:some_atom)
    "some_atom"

    iex> maybe_to_string([1, 2, 3])
    "1, 2, 3"

    iex> maybe_to_string({:a, :tuple})
    "a: tuple"

    iex> maybe_to_string([a: 1, b: 2])
    "a: 1, b: 2" 

    iex> maybe_to_string([a: 1, b: %{}])
    "a: 1, b: "

# `object_ap_id_of`

The ap_id of an activity's wrapped object (`data->'object'`, a map or string), or `nil`.

# `one`

Run a query expecting at most one row: `{:ok, row}` or `{:error, :not_found}`.

# `origin`

The origin of a URL as FEP-fe34 compares them: scheme, host and port, with the default port filled in so `https://a` and `https://a:443` are one origin. `nil` when it is not a URL with a host.

    iex> ActivityPub.Utils.origin("https://Example.com/users/a") == ActivityPub.Utils.origin("https://example.com:443/other")
    true

    iex> ActivityPub.Utils.origin("http://example.com/a") == ActivityPub.Utils.origin("https://example.com/a")
    false

# `parse_collection_ap_id`

Inverse of `collection_ap_id/2`: parse a collection id into `{:ok, type, uuid}`, or `:error`.

# `public?`

# `public?`

Determines if an object or an activity is public.

# `published_at`

When what a document holds happened, from its `published`, for the `inserted_at` of its row, so lists can be ordered by a column; `nil` when the current date should be used instead.

By how the document reached us (`arrival`):

  * `:ours`: as given, a future one included, so a scheduled post stays out of lists until its time
  * `:fetched` from its origin: however old, as the origin is the authority on it (an old thread, a profile's history), but not a future one
  * `:delivered` to us: only within the last `config :activity_pub, :published_within` (a duration in milliseconds, `to_timeout(day: 4)` by default), so a sender cannot float a post to the top, or bury it among old ones, with a date it chose

Otherwise, and when missing or unreadable, `nil`.

    iex> ActivityPub.Utils.published_at(DateTime.utc_now() |> DateTime.add(-to_timeout(hour: 1), :millisecond) |> DateTime.to_iso8601(), :delivered) |> is_struct(DateTime)
    true

    iex> ActivityPub.Utils.published_at(DateTime.utc_now() |> DateTime.add(to_timeout(day: 1), :millisecond) |> DateTime.to_iso8601(), :delivered)
    nil

# `put_if_present`

# `repo`

# `request_ip`

# `return_json`

# `safe_percent_decode`

Percent-decodes a string from untrusted input. `URI.decode/1` raises on a malformed escape, so such a string is returned as is.

    iex> ActivityPub.Utils.safe_percent_decode("%D0%B8%D0%B2%D0%B0%D0%BD")
    "иван"

    iex> ActivityPub.Utils.safe_percent_decode("100%zz")
    "100%zz"

# `safe_put_in`

# `service_actor`

# `service_actor!`

# `short_hash`

# `single_ap_id`

# `single_ap_id_or_object`

# `some_identifier`

# `stringify_keys`

Takes a map or keyword list, and returns a map with any atom keys converted to string keys. It can optionally do so recursively.

# `text_only`

```elixir
@spec text_only(String.t() | LazyHTML.t() | nil) :: String.t()
```

The text a reader sees in some HTML: tags left out, entities decoded. Takes HTML or a `LazyHTML` document the caller already parsed.

    iex> ActivityPub.Utils.text_only(~s(<a href="/t/x" class="hashtag">#<span>tag</span></a> &amp; more))
    "#tag & more"

# `to_datetime`

A `DateTime` from whichever of the three forms a timestamp reaches us in: a `DateTime`, the `NaiveDateTime` Ecto and Oban hand back, or an ISO8601 string from JSON.

Returns nil for anything unparseable, so a caller comparing against "now" decides for itself what a missing timestamp means rather than inheriting a guess.

## Examples

    iex> ActivityPub.Utils.to_datetime(~N[2026-09-04 12:00:00])
    ~U[2026-09-04 12:00:00Z]

    iex> ActivityPub.Utils.to_datetime("2026-09-04T12:00:00Z")
    ~U[2026-09-04 12:00:00Z]

    iex> ActivityPub.Utils.to_datetime("not a date")
    nil

# `to_string_or_inspect`

# `uid`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
