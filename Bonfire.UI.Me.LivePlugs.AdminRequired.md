# `Bonfire.UI.Me.LivePlugs.AdminRequired`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/live_plugs/admin_required.ex#L1)

Halts unless the current account is an instance admin.

Loads the account if the socket doesn't have one yet (as `Bonfire.UI.Me.LivePlugs.AccountRequired`
does), and preloads `:instance_admin` before asking.

That preload is this plug's job rather than `Bonfire.Me.Accounts.is_admin?/1`'s: it deliberately
returns false for an unloaded assoc instead of preloading, to avoid n+1s and a preload loop. The
current-user query doesn't load it either (the join in `Bonfire.Me.Users.Queries.current/1` is
commented out), so an account reached via `current_user` arrives without it — which silently
rejected genuine admins.

The preloaded account is assigned back, so the rest of the request reuses it rather than
discarding the query and paying for it again.

Defers entirely during the loading-screen phase. On a disconnected mount `LoadCurrentUser` skips
loading the user (keeping only the ids) and sets `__loading_screen__`, so there is nothing here to
check and halting would reject everyone before the socket ever connects.

That phase needs no check of its own: it runs inside the HTTP request, which has already passed
`Bonfire.UI.Me.Plugs.AdminRequired` via the router pipeline. This plug exists for the *connected*
mount, which arrives over the websocket and does not re-run plugs. So route it behind
`pipe_through(:admin_required)` as well — on a route without it, the disconnected mount would be
unguarded.

# `mount`

# `on_mount`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
