# `ActivityPub.Web.Plugs.EnsureHTTPSignaturePlug`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/web/plugs/ensure_http_signature_plug.ex#L5)

Ensures HTTP signature has been validated by previous plugs on ActivityPub requests.

# `call`

# `forbidden`

# `ignore`

# `init`

# `maybe_reject!`

# `signature_required?`

Whether a fetch needs a signature under `mode` (see `ActivityPub.Config.signed_fetch_required/0`), or is served without one anyway: the service actor always, and public actors in `:except_public_actors` mode.

`ActivityPub.Web.Plugs.HTTPSignaturePlug` also asks it, so that a signed fetch that would be served unsigned is not validated, which would mean fetching the signer's key. The route is matched first, so a request for anything but an actor costs only that match.

# `unauthorized`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
