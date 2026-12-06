# `Bonfire.API.GraphQL.FetchPages`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/fetch_pages.ex#L2)

# `t`

```elixir
@type t() :: %Bonfire.API.GraphQL.FetchPages{
  base_filters: list(),
  count_filters: list(),
  count_query: Ecto.Queryable.t() | nil,
  cursor_fn: (term() -&gt; [term()]),
  data_filters: list(),
  data_query: Ecto.Queryable.t() | nil,
  group_fn: (term() -&gt; term()),
  map_counts_fn: (term() -&gt; term()) | nil,
  map_fn: (term() -&gt; term()) | nil,
  page_opts: map(),
  queries: atom(),
  query: atom()
}
```

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
