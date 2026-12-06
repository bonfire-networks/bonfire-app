# `Bonfire.Common.Needles.Pointers.Queries`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/repo/needles/pointers_queries.ex#L2)

Queries for `Needle` Pointers

# `filter`

```elixir
@spec filter(
  any(),
  maybe_improper_list()
  | {:id, binary() | maybe_improper_list()}
  | {:table, binary() | [atom() | binary()]}
) :: any()
```

Filter the query according to arbitrary criteria

# `query`

# `query`

# `query_base`

# `query_base`

Pointers, without deleted ones unless `deleted: true`, and without future-dated (scheduled) ones unless `include_scheduled: true`. Each opt lifts only its own filter.

# `query_incl_deleted`

# `schema_module`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
