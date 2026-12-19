# `Bonfire.Common.Errors`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/errors.ex#L1)

Helpers for handling error messages and exceptions

# `debug_banner`

# `debug_banner_with_trace`

# `debug_exception`

Logs a debug message with exception and stacktrace information.

## Examples

    iex> debug_exception("An error occurred", %RuntimeError{message: "error"}, nil, :error, [])
    # Output: An error occurred: %RuntimeError{message: "error"}
    {:error, "An error occurred"}

# `debug_log`

Logs a debug message with optional exception and stacktrace information.

## Examples

    > debug_log("A debug message", %RuntimeError{message: "error"}, nil, :error)
    # Output: A debug message: %RuntimeError{message: "error"}

    > debug_log("A debug message", nil, nil, :info)
    # Output: A debug message: nil

# `dsn_string`

The DSN string from what `Sentry.Config.dsn/0` gives: Sentry parses the configured DSN into a `%Sentry.DSN{}`, which keeps the string as `original_dsn`.

    iex> Bonfire.Common.Errors.dsn_string(%{original_dsn: "https://public@sentry.example.com/1"})
    "https://public@sentry.example.com/1"

    iex> Bonfire.Common.Errors.dsn_string(nil)
    nil

# `error_msg`

Turns various kinds of errors into an error message string. Used to format errors in a way that can be easily read by the user.

## Examples

    iex> error_msg([{:error, "something went wrong"}])
    ["something went wrong"]

    iex> error_msg(%{message: "custom error"})
    "custom error"

    iex> error_msg(:some_other_error)
    ":some_other_error"

# `format_banner`

Normalizes and formats any throw/error/exit. The message is formatted and displayed in the same format as used by Elixir's CLI.

The third argument is the stacktrace which is used to enrich a normalized error with more information. It is only used when the kind is an error.

## Examples

    iex> format_banner(:error, %RuntimeError{message: "error"})
    "** Elixir.RuntimeError: error"

    iex> format_banner(:throw, :some_reason)
    "** (throw) :some_reason"

    iex> format_banner(:exit, :some_reason)
    "** (exit) :some_reason"

    > format_banner({:EXIT, self()}, :some_reason)
    "** (EXIT from #PID<0.780.0>) :some_reason"

# `map_error`

Maps an error tuple to a new value using the provided function.

## Examples

    iex> map_error({:error, :some_error}, &(&1 |> to_string()))
    "some_error"

    iex> map_error(42, &(&1 * 2))
    42

# `maybe_ok_error`

```elixir
@spec maybe_ok_error(any(), any()) :: any()
```

Applies `change_fn` if the first parameter is an `{:ok, val}` tuple, else returns the value.

## Examples

    iex> maybe_ok_error({:ok, 42}, &(&1 * 2))
    {:ok, 84}

    iex> maybe_ok_error({:error, :some_error}, &(&1 * 2))
    {:error, :some_error}

    iex> maybe_ok_error(42, &(&1 * 2))
    42

# `maybe_sentry_dsn`

The configured Sentry DSN as a string, or nil when Sentry is off or not set up. Every Sentry hook checks it.

# `mf_maybe_link_to_code`

# `module_maybe_link_to_code`

# `replace_error`

Replaces the error value in an error tuple with a new value.

## Examples

    iex> replace_error({:error, :old_value}, :new_value)
    {:error, :new_value}

    iex> replace_error(42, :new_value)
    42

# `sentry_before_send`

Sentry `before_send` callback that removes client IP addresses from every event, whichever integration captured it: `user.ip_address` (set by `Sentry.LiveViewHook`), `REMOTE_ADDR` (set by `Sentry.PlugContext`), and the proxy headers that carry the same address.

It also drops `Bonfire.Fail` and `Bonfire.Fail.Auth` exceptions with a 4xx status (eg. not found or unauthorized), since these are expected outcomes rather than bugs.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
