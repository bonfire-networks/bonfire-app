# `Bonfire.Common.HTTP.CappedFinch`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/http/capped_finch.ex#L1)

A Tesla adapter over Finch that stops reading a response at a size limit, instead of reading all of it and comparing afterwards.

As URLs may come from users or remote servers that answer with whatever they like, with the `:max_body_bytes` adapter option set:

- a `content-length` over the limit is refused as soon as the headers are in, before any of the body is read
- a body with no (or a wrong) `content-length` is read only until it goes over the limit, and the connection is then closed

Either way the result is `{:error, :body_too_large}`. Without the option this is `Tesla.Adapter.Finch`, and so are requests with a body that is not a binary (multipart, streams), as those are uploads.

The same adapter exists as `ActivityPub.Federator.HTTP.CappedFinch`, since the ActivityPub library doesn't depend on this one: a fix here belongs there too.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
