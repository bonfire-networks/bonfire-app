# `Bonfire.API.MastoCompat.Test.ValidateResponse`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/testing/validate_response.ex#L2)

A plug for tests, in the `:masto_api` pipeline in the test env only: when enabled, each 200 JSON response of a Mastodon API route is checked against the response schema the Mastodon spec gives for that route (see `Bonfire.API.MastoCompat.Test.MastoSchema.assert_masto_response/3`), and the test making the request fails on any problem. So every test that calls the API checks the shape of what it gets back.

Enabled with `MASTO_VALIDATE=1` (read by `Bonfire.API.GraphQL.RuntimeConfig`), or in a test with `Process.put([:bonfire_api_graphql, Bonfire.API.MastoCompat.Test.ValidateResponse, :enabled], true)`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
