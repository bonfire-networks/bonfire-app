# `ActivityPub.Web.Plugs.AcceptsPlug`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/web/plugs/accepts_plug.ex#L3)

Picks the format for routes that serve both ActivityPub JSON and HTML, as `Phoenix.Controller.accepts/2` does, except that a request listing a JSON type first gets JSON even when it also accepts `*/*`.

Phoenix takes any `Accept` header containing `*/*` for a browser's when the route can serve HTML, whatever is listed first. Friendica, for one, sends `application/activity+json, */*`: it was redirected to the HTML page, which redirected it back here, forever. So this has to agree with what the app's pages do with the same header (in Bonfire, `Bonfire.UI.Common.Plugs.MaybeActivityRedirectPlug`, which also goes by the start of the header).

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
