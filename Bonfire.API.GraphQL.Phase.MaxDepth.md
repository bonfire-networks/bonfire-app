# `Bonfire.API.GraphQL.Phase.MaxDepth`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/phases/max_depth.ex#L2)

Absinthe phase that refuses a document whose fields nest deeper than `:max_depth` (counting through fragments), before it is validated or resolved. Runs on the parsed document, so a hostile query is never expanded.

# `flag_invalid`

```elixir
@spec flag_invalid(node :: Absinthe.Blueprint.node_t()) :: Absinthe.Blueprint.node_t()
```

# `flag_invalid`

```elixir
@spec flag_invalid(node :: Absinthe.Blueprint.node_t(), flag :: atom()) ::
  Absinthe.Blueprint.node_t()
```

# `flag_invalid`

```elixir
@spec flag_invalid(
  node :: Absinthe.Blueprint.node_t(),
  flag :: atom(),
  reason :: String.t()
) ::
  Absinthe.Blueprint.node_t()
```

# `inherit_invalid`

# `put_flag`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
