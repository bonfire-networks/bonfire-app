# `Bonfire.UI.Common.Plugs.LiveViewFormat`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/live_view_format.ex#L1)

A LiveView page renders only as HTML, whatever format the `Accept` header negotiated (`:browser_accepts` lists formats such as `text` and `xml` for the controllers that serve them). Any other format would reach `Plug.Conn.send_resp/3` as an unencoded `{:safe, iodata}` and crash.

When the client asked for `text` or `mjml`, the page renders the way `?_email_format=` shows it: each component with an email template renders that inside the HTML page. This plug puts `"_email_format"` in `conn.params`, which a routed LiveView gets as its params and a controller copies into `current_params`. Such a response must not be kept by a shared cache, see `email_mode?/1`.

Plug it after `accepts` in a router pipeline. Controllers call `live_render/3` from this module instead of `Phoenix.LiveView.Controller`'s (the `:controller` quote in `Bonfire.UI.Common.Web` imports it).

# `call`

# `email_mode?`

Whether the page renders its components as emails (`?_email_format=`, or a client that asked for plain text), which a shared cache must not keep for the URL.

# `init`

# `live_render`

Renders a LiveView from a controller, as HTML. Takes the same arguments as `Phoenix.LiveView.Controller.live_render/3`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
