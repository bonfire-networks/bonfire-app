# `Bonfire.Common.HTTP.Error`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/http/error.ex#L1)

Raised while a streamed response body is read (see `Bonfire.Common.HTTP.get_stream/3`) when the body ends incomplete, so that a halt never stands for a whole body. The `reason` is, for example, `:body_too_large`, `:deadline_exceeded`, `:timeout` or the transport's own error.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
