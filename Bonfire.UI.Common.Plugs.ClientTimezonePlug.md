# `Bonfire.UI.Common.Plugs.ClientTimezonePlug`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/client_timezone_plug.ex#L1)

Sets `client_timezone` in the conn's assigns from the `timezone` cookie that the browser keeps up to date (`bonfire_basic.js`), when it names a real zone (`Bonfire.UI.Common.LivePlugs.Helpers.known_timezone/1`, which also reads the zone a connected LiveView sends), and when no zone is set already. It is how a controller, which has no LiveView socket, knows the zone of a guest.

Limitation: only the conn's assigns get it, so the first (not connected) render of a LiveView page, which reads the session and not the conn's assigns, still doesn't know it, as before.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
