# `Bonfire.API.GraphQL.PageInfo`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/page_info.ex#L2)

Information about this page's relation to a larger result set

# `t`

```elixir
@type t() :: %Bonfire.API.GraphQL.PageInfo{
  end_cursor: binary() | nil,
  has_next_page: true | false | nil,
  has_previous_page: true | false | nil,
  start_cursor: binary() | nil
}
```

# `new`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
