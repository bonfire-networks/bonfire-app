# `Bonfire.Common.Cache.Backend`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/cache/cache_backend.ex#L1)

Low-level dispatch layer between `Bonfire.Common.Cache` and the underlying cache backend.

Supports three types of backends via pattern-matching on the first argument:
- `Cachex` (the module) — delegates to the Cachex API using `opts[:cache_store]` (default `:bonfire_cache`)
- `SimpleDiskCache` — plain filesystem backend; see `Bonfire.Common.Cache.SimpleDiskCache`
- Any Nebulex cache module (e.g. `Bonfire.Common.Cache.NebulexLocalCache`) — delegates to the Nebulex API

All functions accept an `opts` keyword list. Relevant keys include:
- `:cache_store` — Cachex store name atom (default `:bonfire_cache`; ignored for other backends)
- `:expire` — TTL in milliseconds (used for `put/4`)
- `:return` — set to `:path` to get a filesystem path instead of reading the value body into memory;
  supported by `SimpleDiskCache` (returns actual file path) and Nebulex `DiskLFUCache` (returns temp symlink).
  Useful for passing the path to `Plug.Conn.send_file/5` for zero-copy serving.

# `clear`

Clear all entries.

# `delete`

Delete a single key. A Cachex store that isn't running (eg. during `mix ecto.migrate`, where Cachex isn't started at all, so asking it raises) has nothing to delete: `{:ok, false}`.

# `execute_transaction`

Execute a function atomically within the cache. Uses `Cachex.execute!` or `Nebulex.transaction/2`.

# `fetch`

Get a value by key, or run `fun` to load it. Callers that ask for the same missing key at the same time share one run, which happens in a process of its own (see `Cachex.fetch/4` for what `fun` can return). Cachex only.

# `get`

Get a value by key. Pass `return: :path` to get a filesystem path for `send_file/5` instead of reading the body into memory (supported by `SimpleDiskCache` and Nebulex `DiskLFUCache`).

# `get_many`

Get several keys at once. Returns a map of the keys that hold a value (misses are left out). Cachex has no batched get, so its keys are read within a single `Cachex.execute!`; other backends are read key by key.

# `has_key?`

Check whether a key exists. Returns `{:ok, bool}`.

# `put`

Put a value with optional TTL (`opts[:expire]` in ms). Async by default — returns `:ok` immediately and writes in a background task. Pass `async: false` to block until the write completes (e.g. in tests).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
