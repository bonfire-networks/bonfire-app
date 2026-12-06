# `Bonfire.Common.Cache.SimpleDiskCache`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/cache/simple_disk_cache.ex#L1)

A plain filesystem-based cache backend for `Bonfire.Common.Cache.Backend`.

Uses the same `(key, opts)` API as Nebulex modules so it is a drop-in alternative
to `DiskLFUCache` for the `cache_backend` or `disk_cache_backend` config keys in
`MaybeStaticGeneratorPlug`.

Keys are URL paths. Values are written as `index.html` files under `opts[:root_path]`.

Supports `return: :path` to return the file path instead of reading the body —
callers can pass the path directly to `Plug.Conn.send_file/5` for zero-copy serving.

# `delete`

Delete the cached file for a key.

# `disk_path`

Returns the full disk path for a given URL key.

Reads `opts[:root_path]` as the root. Callers must pass this opt; there is no
default here to avoid a dependency on `StaticGenerator` from `bonfire_common`.

# `get`

Get a cached value.

With `return: :path`, returns `{:ok, path}` if the file exists (for use with
`Plug.Conn.send_file/5`) rather than reading the body into memory.

# `has_key?`

Check whether a cached file exists.

# `put`

Write a value to disk. Creates parent directories as needed.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
