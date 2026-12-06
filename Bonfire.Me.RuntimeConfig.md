# `Bonfire.Me.RuntimeConfig`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/runtime_config.ex#L1)

# `config`

# `config_module`

# `email_link_grace_seconds`

Seconds an emailed link (signup confirmation, sign-in or password reset) keeps working after it was first used, from the `EMAIL_LINK_GRACE_SECONDS` env var. A whole number from 0 up, where 0 makes links strictly single-use. Returns `nil` when the variable is unset or empty, so the default applies. An invalid value also returns `nil`, with a warning.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
