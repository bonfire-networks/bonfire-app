# `Bonfire.Common.ContextModule`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/extension_behaviours/context_module.ex#L2)

Find a context or query module via its schema, backed by a global cache of known modules.

# `context_module`
*optional* 

```elixir
@callback context_module() :: any()
```

Declares a context module

# `query_module`
*optional* 

```elixir
@callback query_module() :: atom()
```

Points to the related queries module

# `schema_module`
*optional* 

```elixir
@callback schema_module() :: atom()
```

Points to the related schema module

# `apply_error`

# `context_function_error`

# `context_module`

Get a context identified by schema

# `context_module!`

Look up a context, throw :not_found if not found.

# `context_modules`

```elixir
@spec context_modules([binary() | atom()]) :: [binary()]
```

Look up many contexts at once, throw :not_found if any of them are not found

# `linked_query_modules`

# `linked_schema_modules`

# `linked_verb_modules`

# `maybe_apply`

Given an object or schema module name, run a function on the associated context module.
TODO: refactor to re-use Utils.maybe_apply?

# `maybe_context_module`

# `modules`

```elixir
@spec modules() :: [atom()]
```

# `modules_all`

```elixir
@spec modules_all() :: [atom()]
```

Every context module this app knows about: those declaring `ContextModule`, plus those inferred from the other two behaviours.

# `modules_inferred`

```elixir
@spec modules_inferred() :: [atom()]
```

Context modules named by schema or query modules via their `context_module/0` callback, which do not declare this behaviour themselves.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
