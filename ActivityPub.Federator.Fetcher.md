# `ActivityPub.Federator.Fetcher`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/fetcher.ex#L1)

Handles fetching AS2 objects from remote instances.

# `allowed_recursion?`

Returns `true` if the distance to target object does not exceed max configured value.
Serves to prevent fetching of very long threads, especially useful on smaller instances.
Addresses memory leaks on recursive replies fetching.
Applies to fetching of both ancestor (reply-to) and child (reply) objects.

# `cache_fetch_error`

Remembers that fetching `id` just failed, and why (`reason`, as the fetch gave it: `:not_found` for a 404 or 410, the refusal for a 403, `:network_error` for no answer, `:invalid_json`), as `{:error, {:remote_error, reason}}`, where the checks before a fetch read it (`Object.get_cached(ap_id: id)`), so that the threads and collections naming it don't each fetch it again. Kept for `[:activity_pub, :fetch_error_cache_ttl]` (default a minute), short so that a later request, eg. joining a group whose collection could not be read when it was found, tries again; `false` or `0` caches no errors.

# `cached_or_handle_incoming`

# `context_opener`

The AP id of the post that opens the thread `context` names, as its collection gave it when it was fetched in this process (see `maybe_fetch_context_opener/2`).

# `created_object`

The object a stored `Create` is about, with the `Create`'s pointer (what the adapter made of it): what storing an object returns, as a standalone object is stored inside a virtual `Create` (`Transformer.handle_incoming/2`). A `Create` that only names its object by id (one we already held, eg. ingested while its own thread `context` was being fetched) is followed to the stored object. Anything else is returned as it is, as is a `Create` whose object we don't hold.

# `enqueue_fetch`

# `fetch_collection`

# `fetch_fresh_object_from_id`

# `fetch_object_from_id`

Checks if an object exists in the AP and Adapter databases and fetches and creates it if not.

# `fetch_objects_from_id`

# `fetch_outbox`

# `fetch_remote_object_from_id`

Fetches an AS2 object from remote AP ID.

The part of an id after `#` is not sent to a server, so an id with one (eg. a Mastodon like, `https://host/users/alice#likes/1`) gets whatever is at the address before it (there, the liker). That is taken only when its id is exactly the one asked for, else this gives `{:error, :not_found}`. Nothing is requested when we already hold what is at that address, under its own id.

# `fetch_replies`

# `fetch_thread`

# `get_cached_object_or_fetch_pointer_id`

Checks if an object exists in the AP database and prepares it if not (local objects only).

# `get_cached_or_fetch_object`

Returns a cached object or fetches, stores, and returns it.
Always returns `{:ok, %Object{}}` on success.

# `get_cached_or_fetch_object_json`

Returns cached object data or fetches raw JSON (decoded map).
Returns `{:ok, map}` on success — the map is the raw ActivityStreams JSON.

# `maybe_fetch`

Fetch a list of objects within recursion limits. Used for reply_to/context, and replies or similar collections.

# `maybe_fetch_collection`

# `maybe_parse_header_url`

# `refused?`

Whether a fetch error is the remote refusing us (HTTP 401 or 403), as opposed to failing.

Recognises the errors this module returns for those codes: `:needs_login`, `:forbidden`, or the message read from the response body. An error that was reshaped after leaving the fetcher (eg. wrapped in another tuple, or a body message rewritten) gives `false`.

    iex> ActivityPub.Federator.Fetcher.refused?({:error, :needs_login})
    true
    iex> ActivityPub.Federator.Fetcher.refused?({:error, "Remote response with HTTP 403: blocked"})
    true
    iex> ActivityPub.Federator.Fetcher.refused?({:error, :network_error})
    false

# `signature_refused?`

Whether a fetch error is a 401 whose message says the remote could not verify our signature (it names a signature, authentication, verification or key). That can mean the remote holds a stale copy of our key, or that our signing is broken, so a caller may want to report it where an ordinary refusal is expected.

Reads the message from the response body, so a 401 with no body (`:needs_login`) gives `false`, as does a 403. The words are a guess at what servers send, not a standard: a server that words its message otherwise gives `false`.

    iex> ActivityPub.Federator.Fetcher.signature_refused?({:error, "Remote response with HTTP 401: authentication NOT PASSED for public key"})
    true
    iex> ActivityPub.Federator.Fetcher.signature_refused?({:error, :needs_login})
    false

---

*Consult [api-reference.md](api-reference.md) for complete listing*
