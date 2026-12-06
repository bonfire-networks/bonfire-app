# `Bonfire.UI.Me.Plugs.UserSessionRequired`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/plugs/user_session_required.ex#L1)

Lightweight auth gate for hot endpoints (e.g. tag/@mention autocomplete on every keystroke):
requires an authenticated user SESSION but does NOT load the full user struct from the DB
(unlike `LoadCurrentUser` + `UserRequired`, which query the user and preload associations).

It reads `:current_user_id` straight from the signed session and assigns only that (so downstream
code can use `current_user_or_id/1`, which returns the id when the full user isn't loaded), or
raises `Bonfire.Fail.Auth` (which the framework renders as a 401 JSON error or a login redirect
depending on the request) when there's no authenticated user. Honours the `force_logout` cache.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
