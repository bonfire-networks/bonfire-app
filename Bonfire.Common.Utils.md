# `Bonfire.Common.Utils`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/utils.ex#L1)

Various very commonly used utility functions for the Bonfire application.

This module should contain only a few generic and/or heavily-used functions, and any other functions should be in more specific modules (or in other extensions altogether) for e.g.: 

- `Bonfire.Common.Enums` for functions around maps, structs, keyword lists, and the like
- `Bonfire.Common.Types` for object types
- `Bonfire.Common.URIs` and `Linkify` for URI handling
- `Bonfire.Common.DatesTimes` for date/time helpers
- `Bonfire.Common.E` to extract nested data from an object
- `Bonfire.Common.Errors` and `Bonfire.Fail` for error handling
- `Bonfire.Common.Extend` for functions around modularity
- `Bonfire.Common.Opts` for handling function options
- `Bonfire.Common.Config` for handling app-wide config
- `Bonfire.Common.Settings` for handling account/user/instance level settings
- `Bonfire.Common.HTTP` for HTTP requests
- `Bonfire.Common.Cache` for caching
- `Bonfire.Common.Text` for plain or rich text
- `Bonfire.Common.Localise` for app localisation
- `Bonfire.Common.Media` and `Bonfire.Files` for avatars/images/videos/etc
- `Bonfire.Common.Repo` and `Needle` for database access
- `Bonfire.Common.PubSub` for pub/sub

We may also want to consider reusing functions from existing utils libraries when possible and contributing missing ones there, for example:

- https://hexdocs.pm/moar/readme.html
- https://hexdocs.pm/bunch/api-reference.html
- https://hexdocs.pm/swiss/api-reference.html
- https://hexdocs.pm/wuunder_utils/api-reference.html
- https://github.com/cozy-elixir

# `apply_async_first_ok`

Runs a list of functions in parallel and returns the first `{:ok, result}`,
cancelling any remaining tasks immediately. Returns `{:error, :not_found}` if
none succeed within the timeout.

## Options
  * `:timeout` - milliseconds to wait for any result (default: 5000)

## Examples

    iex> Utils.apply_async_first_ok([fn -> {:error, :nope} end, fn -> {:ok, 42} end])
    {:ok, 42}

    iex> Utils.apply_async_first_ok([fn -> {:error, :a} end, fn -> {:error, :b} end])
    {:error, :not_found}

# `apply_error`

# `apply_task`

Runs a function asynchronously in a Task. Simply a shorthand for calling functions in `Task` and `Task.Supervisor` but with support for multi-tenancy in the spawned process. 

- `Task.async/1` the caller creates a new process links and monitors it. Once the task action finishes, a message is sent to the caller with the result. `Task.await/2` is used to read the message sent by the task. When using `async`, you *must* `await` a reply as they are always sent. 

- `Task.start_link/1` is suggested instead if you are not expecting a reply. It starts a statically supervised task as part of a supervision tree, linked to the calling process (meaning it will be stopped when the caller stops). 

- `Task.start/1` can be used for fire-and-forget tasks, like side-effects, when you have no interest on its results nor if it completes successfully (because if the server is shut down it won't be restarted).

For more serious tasks, consider using `Oban` or `apply_task_supervised/3` for supervised tasks when possible:

- `Task.Supervisor.start_child/2` allows you to start a fire-and-forget task when you don't care about its results or if it completes successfully or not.

- `Task.Supervisor.async/2` + `Task.await/2` allows you to execute tasks concurrently and retrieve its result. If the task fails, the caller will also fail.

## Parameters

- `function`: The type of task to start (e.g. `:async`, `:start_link`, `:start`, or `:await`).
- `fun`: The function to execute async.
- `opts`: Options for task execution, including:
  - `:module` - The module to use for task execution (defaults to `Task`).
  - `:timeout` - How long to wait when using `:await`, or `false` to wait indefinitely (defaults to 60000ms).

## Examples

    # Spawn an unsupervised Task for side effects
    > {apply_task(:start, fn -> IO.puts("Fire-and-forget task") end)
    # Output: "Fire-and-forget task"

    # Spawn a supervised Task
    > apply_task(:start_link, fn -> IO.puts("Supervised task") end)
    # Output: "Supervised task"

    # Start an async Task (which you must await to get the result)
    > apply_task(:async, fn -> IO.puts("Async task") end)
    # Output: "Async task"

    # Run in a Task and wait for the result, killing it if it takes too long
    iex> apply_task(:await, fn -> :hello end, timeout: 5_000)
    {:ok, :hello}

    # Using LiveView's start_async
    > apply_task(:start_async, fn -> {:ok, %{result: "done"}} end, socket: socket, id: "task-123")
    # Returns updated socket with async operation

    # Using LiveView's assign_async
    > apply_task(:assign_async, fn -> {:ok, %{key_to_assign: "value"}} end, socket: socket, keys: [:key_to_assign])
    # Returns updated socket with async assignment

# `apply_task_supervised`

Runs a function asynchronously using `Task.Supervisor`. This is similar to `apply_task(:start_async, fun, opts)` but specifically uses `Task.Supervisor` for supervision.

## Parameters

  - `module`: The supervisor module to use for task execution
  - `fun`: The function to execute async
  - `opts`: Options for task execution, including:
    - `:function` - The `Task.Supervisor` function to use for task execution (defaults to `:async`).

## Examples

    > apply_task_supervised(MySupervisor, fn -> IO.puts("Supervised async task") end)
    ** (EXIT) no process: the process is not alive or there's no process currently associated with the given name, possibly because its application isn't started
    # because `MySupervisor` is not defined and/or started ^

# `current_account`

Returns the current account from socket, assigns, or options.

This function traverses various possible structures to find and return the current account, as a loaded struct or `nil`, never an id (like `current_user/2`). Use `current_account_id/2` for the id, or `current_account_or_id/2` for the struct when there is one and the id otherwise.

## Examples

    iex> Bonfire.Common.Utils.current_account(%{current_account: "2CC0VNTSARE1S01AT10NGR0VPS"})
    nil

    iex> Bonfire.Common.Utils.current_account(%{current_account: %{id: "account1"}})
    %{id: "account1"}

    iex> Bonfire.Common.Utils.current_account(%{assigns: %{current_account: %{id: "account2"}}})
    %{id: "account2"}

    iex> Bonfire.Common.Utils.current_account(%{socket: %{assigns: %{current_account: %{id: "account3"}}}})
    %{id: "account3"}

    iex> Bonfire.Common.Utils.current_account([current_account: %{id: "account4"}])
    %{id: "account4"}

# `current_account_and_or_user_ids`

Returns a list of current account IDs and/or user IDs.

This function returns a keyword list with the current account IDs and/or user IDs.

## Examples

    iex> Bonfire.Common.Utils.current_account_and_or_user_ids(%{current_account_id: "2CC0VNTSARE1S01AT10NGR0VPS", current_user_id: "5EVSER1S0STENS1B1YHVMAN01D"})
    [account: "2CC0VNTSARE1S01AT10NGR0VPS", user: "5EVSER1S0STENS1B1YHVMAN01D"]
    
    iex> Bonfire.Common.Utils.current_account_and_or_user_ids(%{current_account: %{id: "2CC0VNTSARE1S01AT10NGR0VPS"}, current_user: %{id: "5EVSER1S0STENS1B1YHVMAN01D"}})
    [account: "2CC0VNTSARE1S01AT10NGR0VPS", user: "5EVSER1S0STENS1B1YHVMAN01D"]

    iex> Bonfire.Common.Utils.current_account_and_or_user_ids(%{current_account_id: "2CC0VNTSARE1S01AT10NGR0VPS"})
    [account: "2CC0VNTSARE1S01AT10NGR0VPS"]

    iex> Bonfire.Common.Utils.current_account_and_or_user_ids(%{current_user_id: "5EVSER1S0STENS1B1YHVMAN01D"})
    [user: "5EVSER1S0STENS1B1YHVMAN01D"]

    iex> Bonfire.Common.Utils.current_account_and_or_user_ids(%{})
    []

# `current_account_auth!`

(Re)authenticates the current account using the provided password.

Raises an exception if the credentials are invalid.

## Examples

    > Bonfire.Common.Utils.current_account_auth!(%{current_account: %{id: "2CC0VNTSARE1S01AT10NGR0VPS"}}, "wrong-password")
    ** (Bonfire.Fail.Auth) We couldn't find an account with the details you provided.

# `current_account_id`

Returns the current account ID from socket, assigns, or options.

This function traverses various possible structures to find and return the current account ID.

## Examples

    iex> Bonfire.Common.Utils.current_account_id(%{current_account_id: "2CC0VNTSARE1S01AT10NGR0VPS"})
    "2CC0VNTSARE1S01AT10NGR0VPS"

    iex> Bonfire.Common.Utils.current_account_id(%{assigns: %{current_account_id: "2CC0VNTSARE1S01AT10NGR0VPS"}})
    "2CC0VNTSARE1S01AT10NGR0VPS"

    iex> Bonfire.Common.Utils.current_account_id(%{socket: %{assigns: %{current_account_id: "2CC0VNTSARE1S01AT10NGR0VPS"}}})
    "2CC0VNTSARE1S01AT10NGR0VPS"

    iex> Bonfire.Common.Utils.current_account_id("2CC0VNTSARE1S01AT10NGR0VPS")
    "2CC0VNTSARE1S01AT10NGR0VPS"

# `current_account_or_id`

Returns the current account struct if available, otherwise its id. 

Mirrors `current_user_or_id/2`.

Useful when only the account id is needed and the full account struct may not be preloaded, but a `current_account_id` is present in the assigns/socket/opts (or resolvable from a loaded `current_user`). 

# `current_user`

Returns the current user from socket, assigns, or options.

This function traverses various possible structures to find and return the current user.

## Examples

    iex> Bonfire.Common.Utils.current_user(%{current_user: %{id: "user1"}})
    %{id: "user1"}

    iex> Bonfire.Common.Utils.current_user(%{assigns: %{current_user: %{id: "user2"}}})
    %{id: "user2"}

    iex> Bonfire.Common.Utils.current_user(%{socket: %{assigns: %{current_user: %{id: "user3"}}}})
    %{id: "user3"}

    iex> Bonfire.Common.Utils.current_user([current_user: %{id: "user4"}])
    %{id: "user4"}

    iex> Bonfire.Common.Utils.current_user(%{current_user_id: "5EVSER1S0STENS1B1YHVMAN01D"})
    nil

# `current_user_auth!`

(Re)authenticates the current user using the provided password.

Raises an exception if the credentials are invalid.

## Examples

    > Bonfire.Common.Utils.current_user_auth!(%{current_user: %{id: "user1"}}, "password123")
    ** (Bonfire.Fail.Auth) We couldn't find an account with the details you provided. 

# `current_user_id`

Returns the current user ID from socket, assigns, or options.

This function traverses various possible structures to find and return the current user ID.

## Examples

    iex> Bonfire.Common.Utils.current_user_id(%{current_user_id: "5EVSER1S0STENS1B1YHVMAN01D"})
    "5EVSER1S0STENS1B1YHVMAN01D"

    iex> Bonfire.Common.Utils.current_user_id(%{assigns: %{current_user_id: "5EVSER1S0STENS1B1YHVMAN01D"}})
    "5EVSER1S0STENS1B1YHVMAN01D"

    iex> Bonfire.Common.Utils.current_user_id(%{assigns: %{__context__: %{current_user_id: "5EVSER1S0STENS1B1YHVMAN01D"}}})
    "5EVSER1S0STENS1B1YHVMAN01D"

    iex> Bonfire.Common.Utils.current_user_id("5EVSER1S0STENS1B1YHVMAN01D")
    "5EVSER1S0STENS1B1YHVMAN01D"
    
    iex> Bonfire.Common.Utils.current_user_id("invalid id")
    nil

# `current_user_or_id`

Returns the current user or current user ID from socket, assigns, or options.

This function traverses various possible structures to find and return the current user (or current user ID if that's all that's available). 

## Examples

    iex> Bonfire.Common.Utils.current_user_or_id(%{current_user: %{id: "user1"}})
    %{id: "user1"}

    iex> Bonfire.Common.Utils.current_user_or_id(%{current_user_id: "5EVSER1S0STENS1B1YHVMAN01D"})
    "5EVSER1S0STENS1B1YHVMAN01D"

# `current_user_required!`

Ensures that the current user is present and raises an exception if not logged in.

## Examples

    iex> Bonfire.Common.Utils.current_user_required!(%{current_user: %{id: "user1"}})
    %{id: "user1"}

    > Bonfire.Common.Utils.current_user_required!(%{})
    ** (Bonfire.Fail.Auth) You need to log in first. 

# `declared_extension`

# `empty?`

Checks if the given value is `nil`, an empty enumerable, or an empty string.

## Parameters

  - `v`: The value to check.

## Examples

    iex> empty?(nil)
    true

    iex> empty?("")
    true

    iex> empty?([])
    true

    iex> empty?([1, 2, 3])
    false

    iex> empty?("hello")
    false

# `maybe`

Applies the given function if the first parameter is not `nil`.

## Parameters

  - `val`: The value to check.
  - `change_fn`: A function to apply if `val` is not `nil`.

## Examples

    iex> maybe(nil, fn x -> x * 2 end)
    nil

    iex> maybe(3, fn x -> x * 2 end)
    6

# `maybe_apply`

  Helper for calling hypothetical functions another modules. 
  
Attempts to apply a function from a specified module with the given arguments and returns the result. 

Returns an error if the function is not defined,  unless a fallback function was provided to be invoked, or a fallback value to be returned.

## Parameters

  - `module`: The module to check for the function.
  - `funs`: A list of function names (atoms) to try.
  - `args`: Arguments to pass to the function.
  - `opts`: Options for error handling and fallback. Options include:
    - `:fallback_fun` - A function to call if the primary function is not found.
    - `:fallback_return` - A default return value if the function cannot be applied.

## Examples

    iex> maybe_apply(Enum, :map, [[1, 2, 3], &(&1 * 2)])
    [2, 4, 6]

    iex> maybe_apply(Enum, [:nonexistent_fun], [])
    {:error, "None of the functions [:nonexistent_fun] are defined at Elixir.Enum with arity 0"}

    iex> maybe_apply(Enum, [:nonexistent_fun], [], fallback_fun: fn error, _args, _opts -> raise "Failed" end)
    ** (RuntimeError) Failed

    iex> maybe_apply(SomeModule, [:some_fun], [1, 2, 3], fallback_return: "Failed")
    # Output: [warning] maybe_apply: No such module (Elixir.SomeModule) could be loaded. - with args: ([1, 2, 3])
    "Failed"

# `maybe_apply_error`

# `maybe_apply_fallback`

# `maybe_from_opts`

Returns the value of a key from options keyword list or map, or a fallback if not present or empty.

# `nothing?`

Checks if the given value is `nil`, `false`, `0`, or an empty value (using `empty?/1`).

## Parameters

  - `v`: The value to check.

## Examples

    iex> nothing?(nil)
    true

    iex> nothing?(false)
    true

    iex> nothing?(0)
    true

    iex> nothing?("")
    true

    iex> nothing?([1, 2, 3])
    false

    iex> nothing?("hello")
    false

# `round_nearest`

Rounds a number and uses `Bonfire.Common.Localise.Cldr.Number.to_string/2` function to format into a human readable string.

## Examples

    iex> round_nearest(1234)
    "1K"

    iex> round_nearest(1600000)
    "2M"

# `round_nearest`

Rounds a number to the nearest specified target. 

## Parameters

  - `num`: The number to round.
  - `target`: The target to round to (optional).

## Examples

    iex> round_nearest(1234, 10)
    1230

    iex> round_nearest(1234, 100)
    1200

    iex> round_nearest(1234, 1000)
    1000

# `show_unimplemented?`

Whether to show features, options, or UI whose backend isn't built yet, so work-in-progress markup can ship hidden rather than commented out. Drop the check from a section once that section works.

For developers, not users. A feature that WORKS but is not yet stable belongs behind the `:experimental_features_enabled` setting instead, which users and admins can opt into.

Defaults to `false`, and is set to `true` in dev and test config. To override:

    # globally at runtime, eg. from an IEx session on a running instance
    Bonfire.Common.Config.put(:show_unimplemented, false)

    # for the current process and its descendants only (avoids the global leak in tests)
    Process.put([:bonfire, :show_unimplemented], false)

# `to_options`

Converts a map, user, socket, tuple, etc, to a keyword list for standardised use as function options.

# `with_lock`

Runs `fun` while holding a lock on `key`, and returns what `fun` returns. A process calling this with a `key` that another process holds waits until that process is done, so work on the same thing (eg. creating a record only if it does not exist yet) is done by one process at a time, while work on different keys runs in parallel.

The lock is held by the BEAM (with `:global.trans/2`) rather than the database, so it holds no DB connection or transaction while waiting, and covers all connected nodes (but not nodes that are not clustered together). It is released when `fun` returns or raises.

A `nil` key runs `fun` without a lock, since there is nothing to serialise on.

## Examples

    iex> Utils.with_lock({:my_resource, 1}, fn -> :done end)
    :done

    iex> Utils.with_lock(nil, fn -> :done end)
    :done

---

*Consult [api-reference.md](api-reference.md) for complete listing*
