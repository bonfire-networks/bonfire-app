# `Bonfire.Common.HTTP.TestServer`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/http/test_server.ex#L1)

A real HTTP server on loopback, for testing code that makes its own requests (through Req, hackney, Finch…) which `Tesla.Mock` can't intercept, e.g. proving that a URL was or wasn't fetched.

Used instead of `Bypass`, which only supports Ranch 1 while the app runs Ranch 2.

# `start`

Starts a server under the current test's supervisor, so it stops with the test, and returns its port.

`handler` receives each request's `Plug.Conn` and returns it with a response set or sent.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
