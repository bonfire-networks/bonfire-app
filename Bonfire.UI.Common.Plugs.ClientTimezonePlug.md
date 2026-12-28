# `Bonfire.UI.Common.Plugs.ClientTimezonePlug`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/client_timezone_plug.ex#L1)

Sets `client_timezone` in the conn's assigns from the `timezone` cookie that the browser keeps up to date (`bonfire_basic.js`), when it names a real zone (`Bonfire.UI.Common.LivePlugs.Helpers.known_timezone/1`, which also reads the zone a connected LiveView sends), and when no zone is set already. It is how a controller, and the first (not connected) render of a LiveView page, know the zone of a guest, who has no LiveView socket (`Bonfire.UI.Common.LivePlugs.Helpers` puts it in the context).

Limitation: guest pages that can be saved and served to every guest (those behind `Bonfire.UI.Common.MaybeStaticGeneratorPlug`, eg. the home page and posts) are rendered without it, as the saved copy would show one visitor's zone to the others. A browser that has not stored its cookie yet (its first page on the instance) has none either.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
