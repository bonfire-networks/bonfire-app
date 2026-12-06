# `Bonfire.UI.Common.LivePlugs.Locale`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/live_plugs/locale.ex#L1)

# `assign_put_locale`

# `detect_for_conn`

Detects the locale from the request's `Accept-Language` and stores the browser's other languages: for a request where no user or account is loaded to take it from (a guest, a forced logout, a failed load). Only a session with a login also gets the extras written to it, so a guest gets no session write and no cookie.

# `mount`

# `on_mount`

# `preferred_locales`

The languages to render in, in order of preference: a user's language and their "Other languages I understand", then the browser's other languages (`browser_extras`), then the instance's `extra_locales`. The first one that exists is the page language (see `Bonfire.Common.Localise.put_best_locale_match/3`) and `put_fallback_extras/1` uses the others for strings it has not translated, until English (nothing after it is reached).

For a visitor with no user the instance's default language comes after the browser's languages, so an English default cannot end the list before them.

# `put_locale_for`

For a controller page once the user is loaded (the `LoadCurrentUser` plug), or the account when the session has no user yet (the `LoadCurrentAccount` plug): sets the locale the way the on_mount does, from `preferred_locales/3`, with the browser's extras taken from the session where the `set_locale` plug wrote them.

# `put_locale_for_account`

For a controller page whose session has an account but no user (eg. the user picker): the account's own language, its extras, the browser's and the instance's, as `put_locale_for/2`. An account that set no language of its own gets browser detection, as a guest does, rather than the instance default. Returns the conn.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
