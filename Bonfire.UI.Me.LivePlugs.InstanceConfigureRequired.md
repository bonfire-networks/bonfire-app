# `Bonfire.UI.Me.LivePlugs.InstanceConfigureRequired`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/live_plugs/instance_configure_required.ex#L1)

Halts unless the current account may configure the instance (`Bonfire.Common.Settings.can_configure_instance?/1`), for the live connection, which doesn't re-run plugs. Route it behind the plug of the same name as well, which guards the first page load.

Checks only once connected, as `Bonfire.UI.Me.LivePlugs.AdminRequired` reasons: a disconnected mount runs inside the HTTP request, which has already passed the plug (and during the loading screen the user isn't loaded yet).

# `mount`

# `on_mount`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
