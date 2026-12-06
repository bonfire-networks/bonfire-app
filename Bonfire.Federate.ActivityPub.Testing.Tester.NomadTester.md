# `Bonfire.Federate.ActivityPub.Testing.Tester.NomadTester`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/testing/tester/nomad_tester.ex#L3)

An account acting through `Bonfire.Federate.ActivityPub.Nomad`, as Bring your own identity's users will: its actions go through the contexts' `nomad` functions (`Posts.nomad(:publish, ...)`, `Follows.nomad(:follow, ...)`), and its reads through `Nomad`, so a test covers the path real code takes, whichever server the account is on.

Which account, from the context it is made with (`context[:account]`, or `Tester.new({Tester.NomadTester, account}, context)`):

  * `:local` (the default): the test's local user, `context[:local][:user]`
  * `{:dance_instance, :remote}`: the dance's remote user, local on the dance's other instance, so acting there as `:local` does here: every call runs in `Bonfire.Common.TestInstanceRepo.apply/1`, and what it accepted of a delivery is read from that instance's database (the strongest evidence a tester can give)
  * `{:graphql, :local}`: the test's local user, through our GraphQL API in process (`nomad_transport: :graphql`)
  * `{:graphql, :remote}`: the dance's remote user, as our instance knows them, through the other instance's GraphQL API over HTTP, with a token from its `login` mutation
  * `{:mastodon_api, server}`: a real server's account, the `.env` one for `server` (`LIVE_TEST_<NAME>_URL` and `LIVE_TEST_<NAME>_TOKEN`, see `Testing.MastodonApi.from_env/1`), acting as its remote user here with its token. Only the live recipe runs it (`:live_federation`), as it reaches a real server, which has to reach our instance in turn.

The two differ only in their opts (a token for the API) and in what a real server needs: waiting for it, cleaning up after a test (`unfollow`), and reading back through its API what it did with a delivery.

# `found_post`

A post as `Testing.Tester`'s `found_post` map, from whichever form the transport gave it in: a Bonfire post (its HTML body, its hashtags' names, its media with their alt text, and whether it is sensitive; the dance's other instance is a Bonfire too, so it uses this as well), or a Mastodon API status.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
