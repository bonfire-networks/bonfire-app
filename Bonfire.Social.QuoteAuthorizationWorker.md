# `Bonfire.Social.QuoteAuthorizationWorker`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/workers/quote_authorization_worker.ex#L2)

Checks the quote authorization of an incoming post, which has to be fetched from the quoted author's server, so that receiving the post doesn't wait for it. See `Bonfire.Social.Quotes.apply_authorization_check/2`.

Tried again only when the authorization couldn't be checked, not when it isn't valid.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
