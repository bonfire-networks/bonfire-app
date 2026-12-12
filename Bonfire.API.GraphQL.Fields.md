# `Bonfire.API.GraphQL.Fields`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/fields.ex#L2)

# `t`

```elixir
@type t() :: %Bonfire.API.GraphQL.Fields{data: map()}
```

# `get`

```elixir
@spec get(fields :: t(), key :: term(), default :: term()) :: term()
```

Returns the result corresponding to the given key, or the given default (or nil).

# `getter`

```elixir
@spec getter(key :: term(), default :: term()) :: (%{required(term()) =&gt; term()} -&gt;
                                               term())
```

Returns a post-batch callback function which calls get with the
provided key and optional default value (or nil).

# `merge`

```elixir
@spec merge([t()]) :: t()
```

Merges several Fields into one: the lists under the same key are joined in order

# `new`

```elixir
@spec new(data :: [term()], group_fn :: (term() -&gt; term())) :: t()
```

Creates a new Fields from the data and a grouping function

# `new`

```elixir
@spec new(
  data :: [term()],
  group_fn :: (term() -&gt; term()),
  map_fn :: (term() -&gt; term())
) :: t()
```

# `new_grouped`

```elixir
@spec new_grouped(data :: [term()], group_fn :: (term() -&gt; term())) :: t()
```

Creates a new Fields where each key holds the list of all its items, for a parent with many children. `new/2` instead requires one item per key

---

*Consult [api-reference.md](api-reference.md) for complete listing*
