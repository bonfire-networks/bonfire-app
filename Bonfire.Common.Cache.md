# `Bonfire.Common.Cache`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/cache/cache.ex#L1)

Helpers for caching data and operations.

This module provides functions to efficiently cache values and function results, with automatic expiration. Use it to avoid repeating expensive operations.

# `args_to_string`

Converts function arguments to a string representation for cache keys.

For large argument lists, it creates a hash to keep keys at a reasonable length.

## Examples

    iex> Bonfire.Common.Cache.args_to_string(["hello"])
    "\"hello\""
    
    iex> Bonfire.Common.Cache.args_to_string("hello")
    "\"hello\""
    
    iex> Bonfire.Common.Cache.args_to_string([1, 2, 3, 4, 5])
    "1, 2, 3, 4, 5"

    iex> Bonfire.Common.Cache.args_to_string([0, [1, 2, 3, 4, 5]])
    "0, [1, 2, 3, 4, 5]"
    
    # For very long arguments, generates a hash
    > Bonfire.Common.Cache.args_to_string(Enum.to_list(1..100))
    # Returns a hashed string

# `cached_preloads_for_objects`

Efficiently preloads and caches data for a list of objects.

This function is useful when you need to fetch related data for a collection of objects (e.g. associations for a list of Ecto structs), and want to cache the results and minimize database queries.

## Parameters
  * `name` - A name for this type of preload, used as part of the cache key
  * `objects` - List of objects that need preloading
  * `fun` - A function that takes a list of IDs and returns a map of `{id, preloaded_data}`

## Examples

    iex> users = [%{id: "01BX5ZZKBKACTAV9WEVGEMMVRZ", name: "Alice"}, %{id: "01BX5ZZKBKACTAV9WEVGEMMVS0", name: "Bob"}]
    iex> loader = fn ids -> 
    ...>   # Simulating a database call that returns posts for users
    ...>   Enum.map(ids, fn id -> {id, ["Post by User"]} end) |> Map.new()
    ...> end
    iex> Bonfire.Common.Cache.cached_preloads_for_objects("user_posts", users, loader)
    %{"01BX5ZZKBKACTAV9WEVGEMMVRZ" => ["Post by User"], "01BX5ZZKBKACTAV9WEVGEMMVS0" => ["Post by User"]}
    
    # On subsequent calls, data will be retrieved from cache

# `caps_for_ram`

Works out the entry cap of each Cachex store from the RAM of the instance, as a map of store name to cap.

Each cap is today's cap multiplied by `share` of the RAM in bytes, divided by the reference: the sum over the stores of today's cap times the store's average entry size in bytes. So at the reference size the caps are today's caps, and they grow in proportion to the RAM. A cap is at least 1. A store with no entry size in `:entry_bytes` keeps today's cap and is left out of the reference. With a RAM of `nil` (or not above 0) every store keeps today's cap.

Limitations and drawbacks:
  * It is an estimate. The default `:entry_bytes` are averages of `:erlang.external_size/1` over the first 200 entries of each store, measured once on one instance. Another instance, with other content or other traffic, can have much bigger or smaller entries, so the memory the caches really use can be well above or below `share`.
  * `:erlang.external_size/1` is the size of the term when serialised, which is not what the table holds in memory: `:ets.info(table, :memory)` (what `Cachex.inspect/2` reports as memory) is different, and leaves out binaries over 64 bytes, which are stored off the table. Values such as cached HTTP bodies are counted by the first and not by the second.
  * Cachex caps by the number of entries, not by memory, so a store full of unusually big entries can use more than its share. The result only applies at boot (the caps are given to the cache hooks as they start): changing the RAM or the config later does nothing until a restart.
  * The result does not count the caches of other libraries, nor the rest of the application.

Alternatives when that matters: set the cap of a store by hand (`BONFIRE_CACHE_MAX_ENTRIES` for `:bonfire_cache`), re-measure the average entry sizes on your own instance and set `:entry_bytes` in the config, or use a cache backend that limits memory (with the drawbacks of its own: the Nebulex local adapter evicts a whole generation at a time and measures memory the same way as ETS).

To size the caches from a fixed number of bytes instead of a part of the RAM, pass the budget in MB as `ram_mb` and `share: 1`.

## Options
  * `:share` - the part of the RAM (0 to 1) that the caches may use, from the config `:ram_share` of this module (default 0.05)
  * `:caps` - a map of store name to today's cap, from the config `:caps` of this module
  * `:entry_bytes` - a map of store name to the average size of an entry in bytes, from the config `:entry_bytes` of this module

## Examples

    iex> Bonfire.Common.Cache.caps_for_ram(nil, caps: %{a: 100}, entry_bytes: %{a: 1000})
    %{a: 100}

# `default_cache_backend`

Returns the default cache backend module.

## Examples

    iex> Bonfire.Common.Cache.default_cache_backend()
    Cachex

# `get`

Retrieves a value from the cache with the given key.

Returns `{:ok, value}` if the key exists, `{:ok, nil}` if the key does not exist, or `{:error, reason}` if there was an error.

## Options
  * `:cache_backend` - The cache backend module to use (defaults to `Cachex`)
  * `:cache_store` - The Cachex store atom (defaults to :bonfire_cache; ignored for Nebulex backends)

## Examples

    iex> Bonfire.Common.Cache.put("fetch_me", "hello", async: false)
    iex> Bonfire.Common.Cache.get("fetch_me")
    {:ok, "hello"}
    
    iex> Bonfire.Common.Cache.get("non_existent_key")
    {:ok, nil}

# `get!`

Retrieves a value from the cache with the given key and unwraps the result.

Returns the value if the key exists or nil if it doesn't exist or there was an error.

## Options
  * `:cache_backend` - The cache backend module to use (defaults to `Cachex`)
  * `:cache_store` - The Cachex store atom (defaults to :bonfire_cache; ignored for Nebulex backends)

## Examples

    iex> Bonfire.Common.Cache.put("my_key", "my_value", async: false)
    iex> Bonfire.Common.Cache.get!("my_key")
    "my_value"
    
    iex> Bonfire.Common.Cache.get!("missing_key")
    nil

# `get_many`

Retrieves several values from the cache in one call.

Returns a map of the keys that hold a value to their values; keys that are missing (or hold `nil`) are left out. An empty list returns an empty map.

## Options
  * `:cache_backend` - The cache backend module to use (defaults to `Cachex`)
  * `:cache_store` - The Cachex store atom (defaults to :bonfire_cache; ignored for Nebulex backends)

## Examples

    iex> Bonfire.Common.Cache.put("many_a", 1, async: false)
    iex> Bonfire.Common.Cache.get_many(["many_a", "many_missing"])
    %{"many_a" => 1}

    iex> Bonfire.Common.Cache.get_many([])
    %{}

# `key_for_call`

Generates a cache key for a function and its arguments.

This function is used internally by `maybe_apply_cached/3` to create consistent cache keys based on function references and their arguments.

## Examples

    iex> Bonfire.Common.Cache.key_for_call(fn x -> x * 2 end, [21])
    iex> # Returns something like "fn/1 in Bonfire.Common.Cache.key_for_call/2(21)"
    iex> # FYI actual result in doctest is more like "Bonfire.Common.CashTest."doctest Bonfire.Common.Cache.key_for_call/2 (13)"/1(21)"
    
    iex> Bonfire.Common.Cache.key_for_call({String, :upcase}, "hello")
    "String.upcase(\"hello\")"

    iex> Bonfire.Common.Cache.key_for_call({String, :upcase}, ["hello"])
    "String.upcase(\"hello\")"
    
    iex> Bonfire.Common.Cache.key_for_call({Map, :get}, [%{"a"=>1, b: 2}, :a])
    "Map.get([{:b, 2}, {\"a\", 1}], :a)"

# `maybe_apply_cached`

Takes a function (or module and function names) and a set of arguments for that function,  and tries to fetch the previous result of running that function from the in-memory cache, and if it's not in the cache it executes the function, and caches and returns the result.

Uses the MFA (module name/function name/arguments used) to generate the cache key (see `key_for_call/2` and `args_to_string/1`).

## Options
  * `:cache_store` - The cache store to use (defaults to :bonfire_cache)
  * `:cache_key` - Custom cache key to use (defaults to auto-generated key based on function and args)
  * `:expire` - Time in milliseconds until the cache entry expires (defaults to 21600000ms)
  * `:check_env` - When set to false, bypasses error-retry logic in dev environment (defaults to true)
  * `:guard` - When true, an exception raised by the function is logged and reported, and becomes `{:error, exception}`, which the cache keeps for 5 minutes so the failing function is not run again on every call. Without it a raise reaches the caller. Use it for a function whose failure should not take the caller down (eg. a widget's query)
  * `:fallback` - The value to give in place of any `{:error, _}` the function returned, raised (with `:guard`) or had cached. Without it the caller gets the error tuple. Note that it also replaces an error the function returns by design, so use it only where the caller has no use for the error
  * `:group` - Any term naming a group of entries, which `remove_group/2` makes unreachable all at once. The entries of a removed group are not deleted: they stay in memory until their TTL or a prune and count toward the cache's size cap meanwhile, so for large values or long TTLs use a short `:expire`, or `remove/2` for keys you know (see `remove_group/2` for the details and other alternatives)
  * `:single_flight` - When true, callers that ask for the same missing entry at the same time wait for one run of the function and share its result, instead of each running it. Use it for a slow function whose entry many people share (eg. a trending list). Cachex only: other backends ignore it. Limitations:
      * The function runs in another process, so it can't read what the caller keeps in its process dictionary (eg. the current locale): pass what it needs as arguments. If it raises, each waiting caller gets the exception, as without this option.
      * A caller waits for as long as the run takes, so the function needs a time limit of its own (as database queries have).
      * With `cache: :refresh` or `cache: :reset` while a run is in progress, that run still stores its result when it ends, and the refresh gets that result too. When that matters, use `:group` and `remove_group/2`, which changes the key.

## Examples

    iex> Bonfire.Common.Cache.maybe_apply_cached({String, :upcase}, ["hello"])
    "HELLO"

    iex> # Second call uses cached result
    iex> Bonfire.Common.Cache.maybe_apply_cached({String, :upcase}, ["hello"])
    "HELLO"

    iex> Bonfire.Common.Cache.maybe_apply_cached(fn x -> x * 2 end, [21])
    42

# `put`

Stores a value in the cache with the given key and options.

## Options
  * `:cache_backend` - The cache backend module to use (defaults to `Cachex`)
  * `:cache_store` - The Cachex store atom (defaults to :bonfire_cache; ignored for Nebulex backends)
  * `:expire` - Time in milliseconds until the cache entry expires (defaults to 21600000ms meaning 6 hours); pass `expire: nil` for an entry that never expires

## Examples

    iex> Bonfire.Common.Cache.put("my_key", "my_value", async: false)
    "my_value"
    iex> Bonfire.Common.Cache.get("my_key")
    {:ok, "my_value"}

    iex> Bonfire.Common.Cache.put("expires_soon", "temporary", expire: 1000)
    "temporary"

# `remove`

Removes the entry associated with a key from the cache.

## Options
  * `:cache_backend` - The cache backend module to use (defaults to `Cachex`)
  * `:cache_store` - The Cachex store atom (defaults to :bonfire_cache; ignored for Nebulex backends)

## Examples

    iex> Bonfire.Common.Cache.put("delete_me", "value", async: false)
    iex> Bonfire.Common.Cache.remove("delete_me")
    iex> Bonfire.Common.Cache.get!("delete_me")
    nil

# `remove_all`

Clears all entries from the cache.

## Options
  * `:cache_backend` - The cache backend module to use (defaults to `Cachex`)
  * `:cache_store` - The Cachex store atom (defaults to :bonfire_cache; ignored for Nebulex backends)

## Examples

    iex> Bonfire.Common.Cache.remove_all()
    iex> Bonfire.Common.Cache.put("key1", "value1", async: false)
    iex> Bonfire.Common.Cache.put("key2", "value2", async: false)
    iex> _removed_count = Bonfire.Common.Cache.remove_all()
    iex> Bonfire.Common.Cache.get!("key1")
    nil

# `remove_group`

Makes every result cached with `maybe_apply_cached/3` and the option `group: group` unreachable, so the next call runs the function again. The entries are not deleted: the group's generation, which is part of their keys, is increased, so they are never read again.

Limitations:
  * The old entries stay in memory until their TTL (`expire:`, six hours by default) or until the cache is pruned, and until then they count toward the cache's size cap (`:bonfire_cache` holds at most 2,500 entries, and the pruning removes the least recently written first). Many groups removed often, or large values, or long TTLs, can crowd live entries out.
  * The generation is stored with no expiry (an expired one would go back to 0 and bring the old entries back), so each group that was ever removed keeps one small entry.
  * Two removals at once may count once, which still changes the generation.

Alternatives when that matters: pass a short `expire:` to the cached calls, or delete the keys yourself with `remove/2` when you know them.

## Options
  * `:cache_backend` and `:cache_store`, as for `put/3`

# `reset`

Removes the result of a given function ran using `maybe_apply_cached/3` from the cache.

This is useful when you know a cached value is stale and want to force
re-computation on the next call.

## Options
  * `:cache_store` - The cache store to use (defaults to `default_cache_store/0`})

## Examples

    iex> Bonfire.Common.Cache.maybe_apply_cached({String, :upcase}, ["hello"])
    "HELLO"
    iex> Bonfire.Common.Cache.reset({String, :upcase}, ["hello"])
    iex> # Will compute the result again
    iex> Bonfire.Common.Cache.maybe_apply_cached({String, :upcase}, ["hello"])
    "HELLO"

---

*Consult [api-reference.md](api-reference.md) for complete listing*
