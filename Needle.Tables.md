# `Needle.Tables`
[🔗](https://github.com/bonfire-networks/needle/blob/main/lib/tables.ex#L1)

A Global cache of Tables to be queried by their (Pointer) IDs, table
names or Ecto Schema module names.

Use of the Table Service requires:

1. You have run the migrations shipped with this library.
2. You have started `Needle.Tables` before querying.
3. All OTP applications with pointable Ecto Schemata to be added to the schema path.
4. OTP 21.2 or greater, though we recommend using the most recent release available.

While this module is a GenServer, it is only responsible for setup
of the cache and then exits with :ignore having done so. It is not
recommended to restart the service as this will lead to a stop the
world garbage collection of all processes and the copying of the
entire cache to each process that has queried it since its last
local garbage collection.

# `query`

```elixir
@type query() :: binary() | atom()
```

A query is either a table's (database) name or (Pointer) ID as a
binary or the name of its Ecto Schema Module as an atom.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `data`

# `id`

```elixir
@spec id(query()) :: {:ok, integer()} | {:error, Needle.NotFound.t()}
```

Look up a table id by id, name or schema.

# `id!`

```elixir
@spec id!(query()) :: integer()
```

Look up a table id by id, name or schema, raise NotFound if not found.

# `ids!`

```elixir
@spec ids!([binary() | atom()]) :: [binary()]
```

Look up many ids at once, raise NotFound if any of them are not found

# `mixin_modules`

# `schema`

```elixir
@spec schema(query()) :: {:ok, atom()} | {:error, Needle.NotFound.t()}
```

Look up a schema module by id, name or schema

# `schema!`

```elixir
@spec schema!(query()) :: atom()
```

Look up a schema module by id, name or schema, raise NotFound if not found

# `schema?`

# `schema_modules`

# `start_link`

```elixir
@spec start_link(ignored :: term()) :: GenServer.on_start()
```

Populates the global cache with table data via introspection.

# `table`

```elixir
@spec table(query :: query()) ::
  {:ok, Needle.Table.t()} | {:error, Needle.NotFound.t()}
```

Get a Table identified by name, id or module.

# `table!`

```elixir
@spec table!(query()) :: Needle.Table.t()
```

Look up a Table by name or id, raise NotFound if not found.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
