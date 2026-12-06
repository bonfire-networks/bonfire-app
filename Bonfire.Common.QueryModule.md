# `Bonfire.Common.QueryModule`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/extension_behaviours/query_module.ex#L1)

Properly query some data using the appropriate module depending on its schema.
Back by a global cache of known query_modules to be queried by their schema, or vice versa.

# `context_module`
*optional* 

```elixir
@callback context_module() :: atom()
```

Points to the related context module

# `query_module`
*optional* 

```elixir
@callback query_module() :: any()
```

Declares a query module

# `schema_module`
*optional* 

```elixir
@callback schema_module() :: atom()
```

Points to the related schema module

# `app_modules`

# `apply_error`

# `known_query_module`

The query module for a schema, or nil, without warning: for callers where a schema having none is normal and a generic query follows (`Bonfire.Common.Needles.query/3`, which every Dataloader association goes through).

# `linked_context_modules`

# `linked_schema_modules`

# `maybe_query`

# `maybe_query_module`

# `modules`

```elixir
@spec modules() :: [atom()]
```

# `modules_all`

```elixir
@spec modules_all() :: [atom()]
```

Every query module this app knows about: those declaring `QueryModule`, plus those inferred from the other two behaviours.

# `modules_inferred`

```elixir
@spec modules_inferred() :: [atom()]
```

Query modules named by schema or context modules via their `query_module/0` callback, which do not declare this behaviour themselves.

# `query_function_error`

# `query_module`

Get a Queryable identified by name or id.

# `query_module!`

Look up a Queryable by name or id, throw :not_found if not found.

# `query_modules`

```elixir
@spec query_modules([binary() | atom()]) :: [binary()]
```

Look up many ids at once, throw :not_found if any of them are not found

---

*Consult [api-reference.md](api-reference.md) for complete listing*
