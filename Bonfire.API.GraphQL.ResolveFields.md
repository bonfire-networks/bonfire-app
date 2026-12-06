# `Bonfire.API.GraphQL.ResolveFields`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/resolve_fields.ex#L2)

Encapsulates the flow for resolving a field for potentially multiple
parents.

# `getter`

```elixir
@type getter() :: (%{required(term()) =&gt; term()} -&gt; term())
```

# `t`

```elixir
@type t() :: %Bonfire.API.GraphQL.ResolveFields{
  context: term(),
  default: term(),
  fetcher: atom(),
  getter_fn: (context :: term(), default :: term() -&gt; getter()),
  info: map(),
  module: atom()
}
```

# `default_getter`

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
