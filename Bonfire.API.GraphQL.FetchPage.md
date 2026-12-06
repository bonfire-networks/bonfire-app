# `Bonfire.API.GraphQL.FetchPage`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/fetch_page.ex#L2)

# `t`

```elixir
@type t() :: %Bonfire.API.GraphQL.FetchPage{
  base_filters: list(),
  count_filters: list(),
  count_with: :count | :all,
  cursor_fn: (term() -&gt; [term()]),
  data_filters: list(),
  map_count_fn: (term() -&gt; term()) | nil,
  map_fn: (term() -&gt; term()) | nil,
  page_opts: map(),
  queries: atom(),
  query: atom()
}
```

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
