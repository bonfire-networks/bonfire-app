# `Bonfire.UI.Me.Plugs.AdminRequired`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/plugs/admin_required.ex#L1)

Halts unless the current account is an instance admin.

Preloads `:instance_admin` before asking, for the reason described in `Bonfire.UI.Me.LivePlugs.AdminRequired`: `Bonfire.Me.Accounts.is_admin?/1` returns false for an unloaded assoc rather than preloading it, and the current-user query doesn't load it, so an account reached via `current_user` arrives without it and a genuine admin is rejected.

The preloaded account is assigned back, so the rest of the request reuses it rather than discarding the query and paying for it again.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
