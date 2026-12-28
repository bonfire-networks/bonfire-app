# `Bonfire.Social.QuoteAuthorizationWorker`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/workers/quote_authorization_worker.ex#L2)

Checks the quote authorization of an incoming post, which has to be fetched from the quoted author's server, so that receiving the post doesn't wait for it. See `Bonfire.Social.Quotes.apply_authorization_check/2`.

Tried again only when the authorization couldn't be checked, not when it isn't valid. As other federation jobs (`ActivityPub.Federator.Worker.run_job/2`), it waits when rate limited, and is cancelled when a retry wouldn't help: eg. for a quoted post that isn't there, or that is by someone we block or on an instance we don't federate with. The post then stays without its quote, also if the quoted one appears later (eg. it wasn't bridged yet).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
