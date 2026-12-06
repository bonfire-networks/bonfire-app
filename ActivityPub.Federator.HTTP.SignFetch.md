# `ActivityPub.Federator.HTTP.SignFetch`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/http/sign_fetch.ex#L1)

Signs a GET with the actor's key, for each request the stack sends, including each redirect hop.

A signature covers the URL it was made for (`(request-target)` and `host` for draft-cavage, `@target-uri` for RFC 9421), so the signature of the first request does not hold for the URL a redirect points to. Plugged after `Tesla.Middleware.FollowRedirects`, this signs again at every hop, as `ActivityPub.Safety.ORF` checks again.

It only signs a request that is given the `:sign_fetch` option, a keyword list of the options for `ActivityPub.Safety.Keys.maybe_add_fetch_signature_headers/3` (`:current_actor`, `:signature_format`, `:date`). Any other request goes through as it was.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
