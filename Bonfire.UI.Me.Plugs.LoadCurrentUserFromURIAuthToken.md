# `Bonfire.UI.Me.Plugs.LoadCurrentUserFromURIAuthToken`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/plugs/load_current_user_from_uri_auth_token.ex#L1)

Sets `current_user` for routes that feed readers and downloads fetch, from whichever of these comes first, and skips the other: a valid `?token=` (`Bonfire.Me.Auth.URIAuthToken`, which needs no session, so none is read), else the session as `Bonfire.UI.Me.Plugs.LoadCurrentUser` does (which does not look at the token). A token that is not valid for the route, or was rotated, is ignored, so the request gets the session's answer, or a guest's.

The token is for the name given by the `feed:` option, else by the route's `:feed_name` param (`"local"` for a route with none). With a `scope_param:` option (a route param name, eg. `"id"` or `"param"`), it must also have been signed for that param's value, so it works on one subject's or object's URL only; a route without that param needs a token with no scope.

Put it in the router's pipeline before `Bonfire.UI.Common.CacheControlPlug`, which marks the response private when a user is set.

Limitations: the token is in the URL, so it shows in the access logs of whatever serves it. It loads the user and its settings (one query), as the session path does.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
