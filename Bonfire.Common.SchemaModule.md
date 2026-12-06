# `Bonfire.Common.SchemaModule`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/extension_behaviours/schema_module.ex#L1)

Find a context or query module via its schema, backed by a global cache of known schema modules to be queried by their schema, or vice versa (eg. via ContextModule).

# `context_module`
*optional* 

```elixir
@callback context_module() :: atom()
```

Points to the related context module

# `query_module`
*optional* 

```elixir
@callback query_module() :: atom()
```

Points to the related query module

# `schema_module`
*optional* 

```elixir
@callback schema_module() :: any()
```

Declares a schema module

# `app_modules`

# `linked_context_modules`

# `linked_query_modules`

# `modules`

```elixir
@spec modules() :: [atom()]
```

# `modules_all`

```elixir
@spec modules_all() :: [atom()]
```

Every schema this app knows about: those declaring `SchemaModule`, plus those inferred from the other two behaviours.

Prefer this over `modules/0` when you want coverage rather than only modules that opted in.

# `modules_inferred`

```elixir
@spec modules_inferred() :: [atom()]
```

Schemas named by context or query modules via their `schema_module/0` callback, which do not declare this behaviour themselves.

Most schemas are plain Ecto modules in `bonfire_data_*`: it is their context module (`Bonfire.Posts`, `Bonfire.Me.Users`) that declares the relationship, so `modules/0` alone reports a handful where dozens exist.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
