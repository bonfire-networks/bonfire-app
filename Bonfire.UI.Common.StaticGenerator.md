# `Bonfire.UI.Common.StaticGenerator`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/static_generator/static_generator.ex#L1)

Static-site generator which can take a list of URLs served by the current Phoenix server and output static HTML for them

# `base_path`

# `batch`

# `cache_response`

Write a response body directly to the static cache at the given URL path.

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

# `generate`

# `get`

# `maybe_generate`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
