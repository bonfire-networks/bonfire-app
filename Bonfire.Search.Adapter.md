# `Bonfire.Search.Adapter`
[🔗](https://github.com/bonfire-networks/bonfire_search/blob/main/lib/adapters/adapter_behaviour.ex#L1)

Behaviour defining the interface for search adapters in Bonfire.

`use Bonfire.Search.Adapter` to adopt the behaviour and get no-op defaults
for index-management callbacks (only meaningful for external search engines
like Meilisearch, not for DB-based adapters).

# `facets`

```elixir
@type facets() :: map() | list() | nil
```

# `index`

```elixir
@type index() :: atom() | binary()
```

# `object`

```elixir
@type object() :: map() | struct()
```

# `search_opts`

```elixir
@type search_opts() :: map() | keyword()
```

# `search_result`

```elixir
@type search_result() :: map() | nil
```

# `batch_indexing?`

```elixir
@callback batch_indexing?() :: boolean()
```

# `child_specs`
*optional* 

```elixir
@callback child_specs() :: [:supervisor.child_spec()]
```

# `create_index`
*optional* 

```elixir
@callback create_index(binary(), boolean()) :: {:ok, map()} | {:error, term()}
```

# `delete`
*optional* 

```elixir
@callback delete(binary(), binary()) :: {:ok, map()} | {:error, term()}
```

# `healthy?`
*optional* 

```elixir
@callback healthy?() :: boolean()
```

# `index_exists`
*optional* 

```elixir
@callback index_exists(binary()) :: boolean()
```

# `list_facets`
*optional* 

```elixir
@callback list_facets(binary()) :: {:ok, list()} | {:error, term()}
```

# `list_searchable_fields`
*optional* 

```elixir
@callback list_searchable_fields(binary()) :: {:ok, list()} | {:error, term()}
```

# `prepare_for_tests`
*optional* 

```elixir
@callback prepare_for_tests() :: any()
```

# `put_documents`
*optional* 

```elixir
@callback put_documents(object(), binary()) :: {:ok, map()} | {:error, term()}
```

# `reset_after_tests`
*optional* 

```elixir
@callback reset_after_tests() :: any()
```

# `search`

```elixir
@callback search(binary(), search_opts()) :: search_result()
@callback search(binary(), index()) :: search_result()
```

# `search`

```elixir
@callback search(binary(), search_opts(), boolean(), facets()) :: search_result()
```

# `search_by_type`

```elixir
@callback search_by_type(binary(), facets()) :: list() | nil
```

# `set_facets`
*optional* 

```elixir
@callback set_facets(binary(), list() | binary()) :: {:ok, map()} | {:error, term()}
```

# `set_searchable_fields`
*optional* 

```elixir
@callback set_searchable_fields(binary(), list()) :: {:ok, map()} | {:error, term()}
```

# `wait_for_task`
*optional* 

```elixir
@callback wait_for_task(term()) :: {:ok, term()} | {:error, term()}
```

# `await_healthy`

Polls `healthy?/0` with exponential backoff until the adapter is ready or retries are exhausted.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
