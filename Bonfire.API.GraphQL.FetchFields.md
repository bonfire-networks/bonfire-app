# `Bonfire.API.GraphQL.FetchFields`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/fetch_fields.ex#L2)

# `t`

```elixir
@type t() :: %Bonfire.API.GraphQL.FetchFields{
  filters: list(),
  group_fn: (term() -&gt; term()),
  map_fn: (term() -&gt; term()) | nil,
  queries: atom(),
  query: atom()
}
```

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
