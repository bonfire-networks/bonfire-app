# `Bonfire.UI.Common.RateLimit`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/rate_limit.ex#L1)

Rate limiter for Bonfire using Hammer 7.x with ETS backend.

Provides rate limiting for form submissions and other user actions to protect against abuse.

# `check`

Check whether `ip` has exceeded the rate limit for `key_prefix`.

Reads scale_ms and limit from `:bonfire, :rate_limit, key_prefix` config,
falling back to `default_scale_ms` and `default_limit`.

Returns `:ok` if allowed, `{:error, retry_after_seconds}` if denied.

# `child_spec`

# `expires_at`

# `get`

# `hit`

# `inc`

# `set`

# `start_link`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
