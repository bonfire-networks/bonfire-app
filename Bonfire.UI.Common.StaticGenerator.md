# `Bonfire.UI.Common.StaticGenerator`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/static_generator/static_generator.ex#L1)

Static-site generator which can take a list of URLs served by the current Phoenix server and output static HTML for them

# `base_path`

# `batch`

Generates every configured path (see `paths/0`).

# `cache_response`

Write a response body directly to the static cache at the given URL path. With `since:` (the `System.monotonic_time/0` from before the page was rendered), it isn't written if it was purged since then, as it may show what the purge was for.

# `delete_page`

Deletes a page's file and its compressed versions, returning the result for the page itself.

# `dest_path`

Base directory where static files are written.

Reads `output_dir` from opts, then config, then falls back to
`priv/static/public/` under the OTP app's priv dir. If the resolved value
is an absolute path it is used as-is; relative paths are resolved via
`Application.app_dir`.

In tests, set a process-local temp dir:

    Process.put([:bonfire_ui_common, Bonfire.UI.Common.StaticGenerator, :output_dir], "/tmp/my_dir")

# `file_exists_age`

# `file_exists_not_expired`

# `generatable?`

Whether `paths/0` lists the path.

# `generate`

# `get`

Dispatches a GET request in-process through the endpoint, without a network round trip, and returns the resulting conn.

# `mark_purged`

Records that pages are being purged, by `:url` or by `:tag` (which covers every path under it), so that a page rendered before now isn't written after the purge. Call it before deleting the files.

The record is kept in the memory of this node, as the files are on its disk.

# `maybe_generate`

# `paths`

The paths that the batch generates, and the only ones that a request under `/public/` can generate on demand, configured as `config :bonfire_ui_common, Bonfire.UI.Common.StaticGenerator, paths: [...]`. Each is an exact path with no trailing slash: a listed `/about` doesn't allow `/about/<section>`.

A request under `/public/` for any other path answers 404 without rendering anything, so that bots probing random paths cost no page render. To serve other pages from disk, use the cache that `Bonfire.UI.Common.MaybeStaticGeneratorPlug` writes on routes marked `purgeable: true`.

# `purged_since?`

Whether the page at this path, or a tag it is under, was purged at or after the given `System.monotonic_time/0`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
