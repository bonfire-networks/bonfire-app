# `Bonfire.Common.HTTP.CappedFinch`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/http/capped_finch.ex#L1)

A Tesla adapter over Finch that stops reading a response at a size limit, instead of reading all of it and comparing afterwards.

As URLs may come from users or remote servers that answer with whatever they like, with the `:max_body_bytes` adapter option set:

- a `content-length` over the limit is refused as soon as the headers are in, before any of the body is read
- a body with no (or a wrong) `content-length` is read only until it goes over the limit, and the connection is then closed

Either way the result is `{:error, :body_too_large}`.

With `response: :stream` as well, the call returns as soon as the status and headers are in, with `body` a lazy stream of chunks (an empty one for a status outside 200 to 299, whose connection is closed at once). The stream reads one chunk at a time, only when it is asked for, and closing it, or the death of the process that made the call, closes the connection. A body that ends incomplete raises `Bonfire.Common.HTTP.Error` when the stream is read (`:body_too_large` past the limit, `:deadline_exceeded`, or the failed read's own reason). The stream can be read by any process (a `Task`, a tool's stdin feeder): each chunk goes to the process that asked for it. The `:deadline` option (milliseconds) limits the whole call, the wait for the headers and for the consumer included. The task is in the env's `opts` (`:stream_task`), and `stop_stream/1` stops it.

Without the `:max_body_bytes` option this is `Tesla.Adapter.Finch`, and so are requests with a body that is not a binary (multipart, streams), as those are uploads.

The same adapter exists as `ActivityPub.Federator.HTTP.CappedFinch`, since the ActivityPub library doesn't depend on this one: a fix here belongs there too.

# `stop_stream`

Stops the task that reads the response of a streamed call (and so closes its connection), given the `Tesla.Env` it returned. For a caller that decides, once it has the headers, not to read the body. Does nothing for an env that has no such task, and can be called again.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
