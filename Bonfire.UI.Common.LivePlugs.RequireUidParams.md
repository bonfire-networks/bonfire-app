# `Bonfire.UI.Common.LivePlugs.RequireUidParams`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/live_plugs/require_uid_params.ex#L1)

Answers 404 for a request whose path params are not IDs, before the view loads anything: no query, boundary check or render.

Use it with the names of the params to check, before the other `on_mount` hooks, eg. `on_mount {Bonfire.UI.Common.LivePlugs.RequireUidParams, ["id"]}`. A param that is absent is not checked, and a `.md` suffix (the markdown version of a page) is ignored. Note it only applies to views whose path params are all expected to be IDs, not usernames or other names.

# `on_mount`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
