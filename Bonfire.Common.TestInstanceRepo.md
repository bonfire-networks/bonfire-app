# `Bonfire.Common.TestInstanceRepo`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/repo/test_instance_repo.ex#L1)

Special Ecto Repo used for federation testing.

Note: more generic functions are defined in `Bonfire.Common.RepoTemplate`

# `aggregate`

# `aggregate`

# `all`

# `all_by`

# `apply`

Runs code in the context of the test instance (i.e. using the test instance DB)

# `build_deferred_inner_subquery`

Builds a cursor-paginated ID-only subquery for use as the inner half of a deferred join.

The caller passes a query with dedup/ordering already applied. This strips the select
to IDs, applies cursor-aware pagination with a multiplied limit (so enough candidates
survive boundary filtering on the outer query), and returns a subquery ready to be joined.

# `checked_out?`

# `checkout`

# `child_spec`

# `config`

# `custom_preload_fun`

Creates a custom preload function with arbitrary filtering logic.

This allows you to define custom logic for filtering which records get preloaded in associations. The function you provide will receive the list of IDs that would normally be preloaded and should return a filtered list.

## Parameters
- `fun` - A function that takes a list of IDs and returns a filtered list of IDs

## Returns
A function that can be used as a custom preloader in Ecto preload operations.

## Examples

    # Only preload IDs that are even numbers
    even_ids_only_fn = custom_preload_fun(fn ids -> 
      Enum.filter(ids, &(rem(&1, 2) == 0)) 
    end)
    
    Repo.preload(posts, [author: {even_ids_only_fn, [:profile]}])

# `declare_primary_instance`

# `default_endpoint`

# `default_options`

# `default_repo`

# `default_repo_opts`

# `delete`

# `delete!`

# `delete_all`

# `delete_many`

# `disconnect_all`

```elixir
@spec disconnect_all(non_neg_integer(), opts :: Keyword.t()) :: :ok
```

Forces all connections in the repo pool to disconnect within the given interval.

Once this function is called, the pool will disconnect all of its connections
as they are checked in or as they are pinged. Checked in and idle connections
will be randomly disconnected within the given time interval.

If the connection has a backoff configured (which is the case by default),
disconnecting means an attempt at a new connection will be done immediately
after, without starting a new process for each connection. However, if backoff
has been disabled, the connection process will terminate. In such cases,
disconnecting all connections may cause the pool supervisor to restart
depending on the max_restarts/max_seconds configuration of the pool,
so you will want to set those carefully.

If you need connections to be restarted periodically, set the `:max_lifetime`
option in your repository configuration instead.

# `exists?`

# `explain`

```elixir
@spec explain(
  :all | :update_all | :delete_all,
  Ecto.Queryable.t(),
  opts :: Keyword.t()
) ::
  String.t() | Exception.t() | [map()]
```

Executes an EXPLAIN statement or similar for the given query according to its kind and the
adapter in the given repository.

## Examples

    # Postgres
    iex> MyRepo.explain(:all, Post)
    "Seq Scan on posts p0  (cost=0.00..12.12 rows=1 width=443)"

    iex> Ecto.Adapters.SQL.explain(Repo, :all, Post)
    "Seq Scan on posts p0  (cost=0.00..12.12 rows=1 width=443)"

    # MySQL
    iex> MyRepo.explain(:all, from(p in Post, where: p.title == "title")) |> IO.puts()
    +----+-------------+-------+------------+------+---------------+------+---------+------+------+----------+-------------+
    | id | select_type | table | partitions | type | possible_keys | key  | key_len | ref  | rows | filtered | Extra       |
    +----+-------------+-------+------------+------+---------------+------+---------+------+------+----------+-------------+
    |  1 | SIMPLE      | p0    | NULL       | ALL  | NULL          | NULL | NULL    | NULL |    1 |    100.0 | Using where |
    +----+-------------+-------+------------+------+---------------+------+---------+------+------+----------+-------------+

    # Shared opts
    iex> MyRepo.explain(:all, Post, analyze: true, timeout: 20_000)
    "Seq Scan on posts p0  (cost=0.00..11.70 rows=170 width=443) (actual time=0.013..0.013 rows=0 loops=1)\nPlanning Time: 0.031 ms\nExecution Time: 0.021 ms"

It's safe to execute it for updates and deletes, no data change will be committed:

    iex> MyRepo.explain(Repo, :update_all, from(p in Post, update: [set: [title: "new title"]]))
    "Update on posts p0  (cost=0.00..11.70 rows=170 width=449)\n  ->  Seq Scan on posts p0  (cost=0.00..11.70 rows=170 width=449)"

This function is also available under the repository with name `explain`:

    iex> MyRepo.explain(:all, from(p in Post, where: p.title == "title"))
    "Seq Scan on posts p0  (cost=0.00..12.12 rows=1 width=443)\n  Filter: ((title)::text = 'title'::text)"

### Options

Built-in adapters support passing `opts` to the EXPLAIN statement according to the following:

Adapter          | Supported opts
---------------- | --------------
Postgrex         | `analyze`, `verbose`, `costs`, `settings`, `buffers`, `timing`, `summary`, `format`, `plan`, `wrap_in_transaction`
MyXQL            | `format`, `wrap_in_transaction`

All options except `format` are boolean valued and default to `false`.

The allowed `format` values are `:map`, `:yaml`, and `:text`:
  * `:map` is the deserialized JSON encoding.
  * `:yaml` and `:text` return the result as a string.

The built-in adapters support the following formats:
  * Postgrex: `:map`, `:yaml` and `:text`
  * MyXQL: `:map` and `:text`

The `wrap_in_transaction` option is a boolean that controls whether the command is run inside of a
transaction that is rolled back. This is useful when, for example, you'd like to use `analyze: true`
on an update or delete query without modifying data. Defaults to `true`.

The `:plan` option in Postgrex can take the values `:custom` or `:fallback_generic`. When `:custom`
is specified, the explain plan generated will consider the specific values of the query parameters
that are supplied. When using `:fallback_generic`, the specific values of the query parameters will
be ignored. `:fallback_generic` does not use PostgreSQL's built-in support for a generic explain
plan (available as of PostgreSQL 16), but instead uses a special implementation that works for PostgreSQL
versions 12 and above. Defaults to `:custom`.

Any other value passed to `opts` will be forwarded to the underlying adapter query function, including
shared Repo options such as `:timeout`. Non built-in adapters may have specific behaviour and you should
consult their documentation for more details.

For version compatibility, please check your database's documentation:

  * _Postgrex_: [PostgreSQL doc](https://www.postgresql.org/docs/current/sql-explain.html).
  * _MyXQL_: [MySQL doc](https://dev.mysql.com/doc/refman/8.0/en/explain.html).

# `fetch`

```elixir
@spec fetch(atom(), integer() | binary()) :: {:ok, atom()} | {:error, :not_found}
```

Execute a query for one result where the primary key matches the given id, and return either an {:ok, result} tuple or a {:error, :not_found}.

## Examples

    iex> fetch(User, 1)
    {:ok, %User{}}

    iex> fetch(User, 999)
    {:error, :not_found}

# `fetch_all`

Execute a query for multiple results given one or multiple IDs.

## Examples

    iex> fetch_all(User, [1, 2, 3])
    [%User{}, %User{}, %User{}]

    iex> fetch_all(User, 999)
    []

# `fetch_by`

Execute a query for one result (using a keyword list to specify the key/value to query with), and return either an {:ok, result} tuple or a {:error, :not_found}.

## Examples

    iex> fetch_by(User, name: "Alice")
    {:ok, %User{}}

    iex> fetch_by(User, name: "Nonexistent")
    {:error, :not_found}

# `find`

Like `single/1`, except on failure, adds an error to the changeset.

## Examples

    iex> changeset = %Ecto.Changeset{}
    iex> find(from u in User, where: u.id == 1, changeset)
    {:ok, %User{}}

    iex> changeset = %Ecto.Changeset{}
    iex> find(from u in User, where: u.id == 999, changeset)
    {:error, %Ecto.Changeset{}}

# `get`

# `get!`

# `get_by`

# `get_by!`

# `get_dynamic_repo`

# `get_parent_instance_meta`

# `in_transaction?`

# `insert`

# `insert!`

# `insert_all`

# `insert_all_or_ignore`

Insert all or ignore a list of maps into a schema.

## Examples

    iex> insert_all_or_ignore(MySchema, [%{field: "value1"}, %{field: "value2"}])
    {:ok, _result}

# `insert_or_ignore`

Insert or ignore a changeset or struct into a schema.

## Examples

    iex> insert_or_ignore(%Ecto.Changeset{})
    {:ok, _result}

    iex> insert_or_ignore(%MySchema{field: "value"})
    {:ok, _result}

# `insert_or_ignore`

Insert or ignore a map (or iterate over a list of maps) into a schema.

## Examples

    iex> insert_or_ignore(MySchema, %{field: "value"})
    [{:ok, _result}]

    iex> insert_or_ignore(MySchema, [%{field: "value1"}, %{field: "value2"}])
    [{:ok, _result}]

# `insert_or_update`

# `insert_or_update!`

# `load`

# `make_subquery`

# `many`

Execute a query for multiple results and return the results.

## Examples

    iex> many(from u in User)
    [%User{}, %User{}]

    iex> many(from u in User, return: :query)
    #Ecto.Query<...>

# `many_maybe_paginated`

Paginates or not based on `paginate?`. When `paginate?` is a keyword list or map, it is passed directly as pagination opts to avoid re-extraction.

# `many_paginated`

Execute a query for multiple results and return one page of results.
This uses the main implementation for pagination, which is cursor-based and powered by the `Paginator` library.

## Examples

    iex> many_paginated(User, [limit: 10])
    %Paginator.Page{}

# `many_stream`

Streams a query. Pass `pre_execute_fn: fn query -> query end` or `select_only: :id` to transform the query before streaming.

# `maybe_declare_test_instance`

# `maybe_filter_out_future_ulids`

Filters out activities with ULIDs scheduled in the future (timestamp > now).
Should be used in feed queries to hide scheduled posts.

# `maybe_one`

Execute a query for one result and return either a result or a fallback value (`nil` by default).

## Examples

    iex> maybe_one(from u in User, where: u.id == 1)
    %User{}

    iex> maybe_one(from u in User, where: u.id == 999, "fallback")
    "fallback"

# `maybe_preload`

# `maybe_preload_in_opts`

# `maybe_where_ilike`

Add an `ilike` clause to a query if the user query is safe.

## Examples

    iex> maybe_where_ilike(Needle.Pointer, :id, "Alice")
    #Ecto.Query<...>

    iex> maybe_where_ilike(Needle.Pointer, :id, "Al%ice")
    Needle.Pointer 
    # ^ unchanged due to unsafe query

# `oban_insert`

Inserts an Oban job into the correct Oban instance based on the current repo context.
Routes to `Oban.TestInstance` when in the test instance context, otherwise to `Oban`.

# `oban_name`

Returns the Oban instance name for the current repo context.

# `one`

# `one!`

# `paginate`

Different implementation for pagination using Scrivener (used by eg. rauversion).

## Examples

    iex> paginate(User, page: 1, page_size: 10)
    %Scrivener.Page{}

# `pagination_opts`

# `pluck`

Select and return only specific fields (specified as an atom or list of atoms)

## Examples
    > pluck(:id)
    [id1, id2]

    > pluck([:id, :inserted_at])
    [%{id: id1, inserted_at: _}, %{id: id2, inserted_at: _}]

# `preload`

# `preload_all`

# `preload_mixins`

# `prepare_query`

# `prepare_transaction`

# `print_sql`

Print the SQL generated for a given Ecto query.

## Examples

    iex> print_sql(from u in User)
    SELECT ... FROM users ...

# `process_put`

# `put`

Like `insert/1`, but understands remapping changeset errors to attr
names from config (and only config, no overrides at present!)

## Examples

    iex> changeset = %Ecto.Changeset{valid?: false}
    iex> put(changeset)
    {:error, %Ecto.Changeset{}}

# `put_dynamic_repo`

# `put_many`

Like `put/1` but for multiple `changesets`

## Examples

    iex> changesets = [%{valid?: true}, %{valid?: false}]
    iex> put_many(changesets)
    {:error, [%{valid?: false}]}

    iex> changesets = [%{valid?: true}, %{valid?: true}]
    iex> put_many(changesets)
    {:ok, _result}

# `query`

```elixir
@spec query(iodata(), Ecto.Adapters.SQL.query_params(), Keyword.t()) ::
  {:ok, Ecto.Adapters.SQL.query_result()} | {:error, Exception.t()}
```

Runs a custom SQL query.

If the query was successful, it will return an `:ok` tuple containing
a map with at least two keys:

  * `:num_rows` - the number of rows affected
  * `:rows` - the result set as a list. `nil` may be returned
    instead of the list if the command does not yield any row
    as result (but still yields the number of affected rows,
    like a `delete` command without returning would)

## Options

  * `:log` - When false, does not log the query
  * `:timeout` - Execute request timeout, accepts: `:infinity` (default: `15000`);

## Examples

    iex> MyRepo.query("SELECT $1::integer + $2", [40, 2])
    {:ok, %{rows: [[42]], num_rows: 1}}

    iex> Ecto.Adapters.SQL.query(MyRepo, "SELECT $1::integer + $2", [40, 2])
    {:ok, %{rows: [[42]], num_rows: 1}}

# `query!`

```elixir
@spec query!(iodata(), Ecto.Adapters.SQL.query_params(), Keyword.t()) ::
  Ecto.Adapters.SQL.query_result()
```

Same as `query/3` but returns result directly without `:ok` tuple
and raises on invalid queries

# `query_many`

```elixir
@spec query_many(iodata(), Ecto.Adapters.SQL.query_params(), Keyword.t()) ::
  {:ok, [Ecto.Adapters.SQL.query_result()]} | {:error, Exception.t()}
```

Runs a custom SQL query that returns multiple results on the given repo.

In case of success, it must return an `:ok` tuple containing a list of
maps with at least two keys:

  * `:num_rows` - the number of rows affected

  * `:rows` - the result set as a list. `nil` may be returned
    instead of the list if the command does not yield any row
    as result (but still yields the number of affected rows,
    like a `delete` command without returning would)

## Options

  * `:log` - When false, does not log the query
  * `:timeout` - Execute request timeout, accepts: `:infinity` (default: `15000`);

## Examples

    iex> MyRepo.query_many("SELECT $1; SELECT $2;", [40, 2])
    {:ok, [%{rows: [[40]], num_rows: 1}, %{rows: [[2]], num_rows: 1}]}

    iex> Ecto.Adapters.SQL.query_many(MyRepo, "SELECT $1; SELECT $2;", [40, 2])
    {:ok, [%{rows: [[40]], num_rows: 1}, %{rows: [[2]], num_rows: 1}]}

# `query_many!`

```elixir
@spec query_many!(iodata(), Ecto.Adapters.SQL.query_params(), Keyword.t()) :: [
  Ecto.Adapters.SQL.query_result()
]
```

Same as `query_many/4` but returns result directly without `:ok` tuple
and raises on invalid queries

# `refuse_bad_cursors`

Refuses a pagination cursor that can't be decoded, or that was made for other fields than the ones a query pages by, by raising `Bonfire.Fail` with `:bad_request` (a 400). It checks the `:after` and `:before` cursors in `opts` (a keyword list), and costs one decode per cursor and no query. A `nil` or missing cursor is fine.

`cursor_fields_sets` is a list of cursor field lists (eg. `[[{:id, :desc}]]`). A cursor passes if it fits any one of them, so a caller that pages by more than one set of fields can list them all. Returns `:ok` otherwise.

Limits: it only looks at the cursors given in `opts`, not at a `:paginate` option inside it (check that keyword list on its own). Legacy list cursors always pass, as in `Paginator.Config.cursor_matches_fields?/2`. It is called for every paginated query, so there is no need to call it before `many_paginated/3`; call it earlier only to refuse a bad cursor before doing other work.

# `reject_preload_ids`

Creates a custom preload function that excludes specific IDs from being loaded.

This is useful when you want to preload associations but skip loading certain records, for example to avoid loading already-preloaded users or or unnecessary data. 

## Parameters
- `exclude_ids` - A list of IDs to exclude from preloading

## Examples

    # Skip loading specific user IDs when preloading creators
    skip_loading_user_ids = ["user1", "user2"]
    
    Repo.preload(objects, [
      object: [
        created: [
          creator: {repo().reject_preload_ids(skip_loading_user_ids), [:character, profile: :icon]}
        ]
      ]
    ])

    # This will preload all creators except those with IDs in skip_loading_user_ids

# `reload`

# `reload!`

# `rollback`

```elixir
@spec rollback(term()) :: no_return()
```

# `select_only_id`

Strips the select to just `:id` on the root binding.

# `set_child_instance`

# `single`

Execute a query for one result and return either an `{:ok, result}` or `{:error, :not_found}` tuple.

## Examples

    iex> single(from u in User, where: u.id == 1)
    {:ok, %User{}}

    iex> single(from u in User, where: u.id == 999)
    {:error, :not_found}

# `sql`

Executes raw SQL query.

## Examples

    > YourModule.sql("SELECT * FROM pointers")

# `start_link`

# `stop`

# `stream`

# `to_sql`

```elixir
@spec to_sql(:all | :update_all | :delete_all, Ecto.Queryable.t(), Keyword.t()) ::
  {String.t(), Ecto.Adapters.SQL.query_params()}
```

Converts the given query to SQL according to its kind and the
adapter in the given repository.

## Examples

The examples below are meant for reference. Each adapter will
return a different result:

    iex> MyRepo.to_sql(:all, Post)
    {"SELECT p.id, p.title, p.inserted_at, p.created_at FROM posts as p", []}

    iex> MyRepo.to_sql(:update_all, from(p in Post, update: [set: [title: ^"hello"]]))
    {"UPDATE posts AS p SET title = $1", ["hello"]}

    iex> Ecto.Adapters.SQL.to_sql(:all, MyRepo, Post)
    {"SELECT p.id, p.title, p.inserted_at, p.created_at FROM posts as p", []}

# `trace`

Can be used to log specific queries (by calling function) in production.

## Examples

    iex> trace(fn -> Repo.all(User) end)
    [%User{}, %User{}]

# `transact`

# `transact_many`

# `transact_with`

Run a transaction, similar to `Repo.transaction/1`, but it expects an ok or error
tuple. If an error tuple is returned, the transaction is aborted.

## Examples

    iex> transact_with(fn -> {:ok, "success"} end)
    "success"

    iex> transact_with(fn -> {:error, "failure"} end)
    ** (Ecto.RollbackError) Rolling back the DB transaction, error reason: failure

A `Postgrex.Error` raised inside the fun is logged and returned as `{:error, exception}`, with nothing it wrote left behind, since `transaction/1` rolls back as the exception passes through it. The one exception is running nested inside someone else's transaction: Postgres has already aborted that one, so the error is re-raised to unwind it rather than handed back to a caller who would keep querying a dead transaction. This is the path statement-level writes take, since Ecto turns a constraint violation into `Ecto.ConstraintError` only when it has a changeset constraint to match it against, so `insert_all/3` and `update_all/2` surface the raw error instead.

# `transact_with_lock`

As `transact_with/2`, holding a lock on `key` (any term) until the transaction ends, so callers with the same key take turns while others don't wait: eg. two jobs that would each find or make the same record. A Postgres transaction-level advisory lock, on a hash of `key`.

# `transaction`

# `update`

# `update!`

# `update_all`

# `upsert`

Inserts or updates data in the database with upsert semantics.

* `cs` - The changeset or schema to insert or update.
* `keys_or_attrs_to_update` - A list of keys or a map of attributes to update.
* `conflict_target` - The column(s) or constraint to check for conflicts, defaults to `[:id]`.

## Examples

    iex> upsert(%Ecto.Changeset{}, [:field1, :field2])
    {:ok, _result}

    iex> upsert(%Ecto.Changeset{}, %{field1: "value"})
    {:ok, _result}

# `upsert_all`

Insert or update all entries with upsert semantics.

* `schema` - The schema or table name to insert or update.
* `data` - A list of maps containing the data to insert or update.
* `conflict_target` - The column(s) or constraint to check for conflicts, defaults to `[:id]`.

## Examples

    iex> upsert_all(User, [%{id: 1, name: "Alice"}, %{id: 2, name: "Bob"}])
    {:ok, _result}

    iex> upsert_all(User, [%{id: 1, name: "Alice Updated"}], [:id])
    {:ok, _result}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
