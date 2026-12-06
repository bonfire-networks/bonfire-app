# `Bonfire.API.GraphQL.Pages`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/pages.ex#L2)

# `counts`

```elixir
@type counts() :: %{required(term()) =&gt; non_neg_integer()}
```

# `data`

```elixir
@type data() :: %{required(term()) =&gt; term()}
```

# `t`

```elixir
@type t() :: %Bonfire.API.GraphQL.Pages{
  counts: counts(),
  cursor_fn: (term() -&gt; term()),
  data: data(),
  page_opts: term()
}
```

# `get`

Returns a Page for the given key, defaulting to an empty one

# `getter`

Returns a post-batch callback (i.e. the third argument to batch/3)
for a key which calls get() with the callback param and the key

# `new`

Create a new pages from a data map, counts map, cursor function and page opts

# `new`

Create a new Pages from some data rows, count rows and a
grouping key. Groups the data by the grouping key on insertion and
turns the counts into a map ready for lookup on a per-row basis.

Note: if the grouping key is not present in the returned data rows,
this function will crash. Our intuition is that this would mean an
error in the calling code, so we would rather raise it early.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
