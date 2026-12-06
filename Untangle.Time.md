# `Untangle.Time`
[🔗](https://github.com/bonfire-networks/untangle/blob/main/lib/time.ex#L1)

Provides timing utilities for measuring function execution time.

This module offers decorators for measuring and logging the execution time of functions:
- `time()`: Basic measurement of single function calls
- `time_process()`: Tracks count and total time across multiple calls
- `time_tree()`: Captures timing across process trees

Timing is opt-in: set the `UNTANGLE_TIME` env var to `true`, `yes` or `1` (the host app maps it to `config :untangle, time: true`), otherwise the decorated functions run without any timing. Even when enabled, calls are only logged if the logger level is `:debug` and the call takes longer than `:time_slow_min` (default: 10,000 microseconds).

# `disabled?`

# `enabled?`

Whether timing is opted in, i.e. `config :untangle, time: true` (the host app sets it from the `UNTANGLE_TIME` env var). Defaults to `false`.

# `time`
*macro* 

# `time`
*macro* 

# `time`

Decorator that measures and logs execution time of functions.

When applied to a function, this decorator will:
- Measure the function's execution time if the logger level is set to `:debug` 
- Log the execution time if it exceeds a configured threshold (default: 10,000 microseconds)
- Return the function's result unchanged

## Configuration

The minimum time threshold for logging can be configured in your application:

```elixir
config :untangle, :time_slow_min, 10_000  # microseconds
```

## Examples

    defmodule Demo do
      use Untangle.Time
      
      @decorate time()
      def slow_function(ms) do
        Process.sleep(ms)
        :ok
      end
    end

# `time_process`
*macro* 

# `time_process`
*macro* 

# `time_process`

Decorator that aggregates execution counts and times across multiple calls.

When applied to a function, this decorator will:
- Track each call in the process dictionary
- Count the number of executions
- Sum total execution time
- Log detailed statistics when execution time exceeds threshold
- Return the function's result unchanged

## Examples

    defmodule Demo do
      use Untangle.Time
      
      @decorate time_process()
      def repeated_function(ms) do
        Process.sleep(ms)
        :ok
      end
    end

After multiple calls, logs will include call count and total time.

# `time_tree`
*macro* 

# `time_tree`
*macro* 

# `time_tree`

Decorator that measures execution time across a process tree.

When applied to a function, this decorator will:
- Track execution time of the function in the current process and all processes it spawns
- Log detailed timing statistics when execution completes
- Return the function's result unchanged

Requires the [ProcessTree](https://www.hex.pm/packages/process_tree) library to be added to your app's dependencies.

## Examples

    defmodule Demo do
      use Untangle.Time
      
      @decorate time_tree()
      def spawn_function(depth \ 1) do
        Process.sleep(50) 
        if depth < 3 do
          Task.async(fn -> 
            Demo.spawn_function(depth + 1)
          end) 
          |> Task.await()
        end
        :ok
      end
    end

---

*Consult [api-reference.md](api-reference.md) for complete listing*
