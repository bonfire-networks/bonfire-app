# `Bonfire.Federate.ActivityPub.Nomad.GraphQL.Remote`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/nomad/graphql/remote.ex#L1)

`Nomad`'s `{:graphql, :remote}` transport: a user from elsewhere whose server is a Bonfire, through its GraphQL API over HTTP (`/api/graphql`), with the token for it in the opts (`bonfire_graphql_token`). Runs the same document as `GraphQL.Local` does in process (`graphql: {document, variables}`), on their server, and gives back what its one field resolved to.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
