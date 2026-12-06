# `Bonfire.API.GraphQL.PlugPipelines`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/phases/plug_pipelines.ex#L1)

# `default_pipeline`

Pipeline for the public `Absinthe.Plug` endpoint. Enables complexity analysis so abusive
queries are rejected before resolution. NOTE: this is wired only into the public HTTP
endpoint (see the graphql_router `forward`); internal `Absinthe.run/3` calls (the
REST-on-GraphQL reads) use Absinthe's default pipeline and are intentionally NOT limited.

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
