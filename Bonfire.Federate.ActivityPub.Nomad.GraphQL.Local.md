# `Bonfire.Federate.ActivityPub.Nomad.GraphQL.Local`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/nomad/graphql/local.ex#L1)

`Nomad`'s `{:graphql, :local}` transport: our own instance through its GraphQL API, in process, for a local user when the opts ask for it (`nomad_transport: :graphql`). Runs the document the context gave (`graphql: {document, variables}`) against `Bonfire.API.GraphQL.Schema`, as the user, and gives back what its one field resolved to.

It runs the document with `Absinthe.run/3`, with the schema's own context (as `AbsintheClient` does, which only takes documents given at compile time).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
