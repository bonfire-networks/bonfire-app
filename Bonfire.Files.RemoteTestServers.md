# `Bonfire.Files.RemoteTestServers`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/testing/remote_test_servers.ex#L4)

Real local servers (`Bonfire.Common.HTTP.TestServer`) for the tests of what is fetched from a URL. Each is started for the test that calls it, allowlisted for the SSRF check in the calling process, and reports to the calling process what happened to it: `{tag, :hit}` for each request, and a count of what it sent when it ended, `{tag, :closed, sent}` when a write failed because the client closed the connection and `{tag, :finished, sent}` when it had nothing more to send. That is what shows how far a download got, and that a refusal closed the connection.

The tests that use it swap the HTTP adapter to the real Finch one (the test env mocks it).

# `dropping_server`

Sends `part` of a body and then drops the connection, so the body ends incomplete. Reports `{tag, :dropping}` before it does.

# `endless_server`

Answers every request with a status, and with the first chunk, padded to a full chunk, and then chunks of 64 KB until the client closes the connection (or 256 MB are sent).

# `flaky_server`

The first `cut_times` requests get half of `body`, and then (after `stall` ms) the connection is dropped; the later ones get all of it. Each request is reported as `{tag, :hit, n}`, `n` being its number.

# `headerless_server`

The first `cut_times` requests get no answer at all: after `stall` ms the connection is dropped before any header is sent. The later ones get all of `body`. Each request is reported as `{tag, :hit, n}`, `n` being its number.

# `pad`

`body` padded with zeros up to `size` bytes.

# `slow_server`

A small chunk every `every` ms, `count` times at most, for as long as the client reads. Reports the number of chunks as `sent`.

# `start`

Starts a server with the handler given, allowlists it for the SSRF check in the calling process, and returns its `%URI{}`.

# `static_server`

Answers every request with a whole body and the content type given (none when `nil`), which sets its content-length.

# `use_real_http_adapter`

Swaps the HTTP adapter to the real one for the calling test, and restores it when the test ends.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
