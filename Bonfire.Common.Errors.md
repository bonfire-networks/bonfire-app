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

# `expected_fail?`

Whether the error (or `{:error, error}`) is a `Bonfire.Fail` or `Bonfire.Fail.Auth` with a status below 500 (eg. not found, bad request, unauthorized): an expected outcome the user is told about, not a bug to report.

# `fetch_refused_sentry_event`

The Sentry message for a remote fetch given up because the remote refused it (the `[:activity_pub, :fetch, :refused]` telemetry event), as `{message, opts}` for `Sentry.capture_message/2`, or nil when it is not worth reporting.

Only a refusal marked `signature_failed?` is reported: the remote could not verify our signature, which may be our bug (eg. our key or signing). Other refusals (a 403, a 401 naming no signature problem) are expected and give nil. Each host is one Sentry issue (`fingerprint`), so many hosts refusing at once shows as many issues, not one that only grows. Whether the refusal names a signature is guessed from the remote's message (see `ActivityPub.Federator.Fetcher.signature_refused?/1`), so a server that words it otherwise is not reported.

The host is the refusing one only when the job (`oban_worker` tag) was a fetch. For another job it is that of the activity it handled, which needed the fetch.

    iex> Bonfire.Common.Errors.fetch_refused_sentry_event(%{signature_failed?: false, host: "example.local"})
    nil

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

Errors that mean the database is stopped or unreachable are grouped into one Sentry issue per clock hour. By default Sentry groups by stacktrace, so each query cut off by a database restart would be an issue, and an alert, of its own. With the hour, a later restart or outage still alerts.

# `sentry_capture`

What `debug_log/5` sends to Sentry for a logged error, as `{function, args}` for the `Sentry` module, or nil when it sends nothing.

- An exception (or `{:error, exception}`) goes to `Sentry.capture_exception/2`, with the stacktrace when there is one.
- Any other error goes to `Sentry.capture_message/2`, titled with the log message when it is a string, else with the inspected error. The inspected error is in `extra` as `:error`, and the stacktrace is attached when there is one.
- `extra` is the log message: as is when it is a map (eg. a failed job's id, queue, worker and args), else as `:message`.
- A `:uri` in a map log message (eg. the page of a LiveView error) is the event's request URL. It replaces the URL of the process's request context, if one is set.
- Nothing is sent (nil) for a failed job (a map log message with `:queue`, as `Bonfire.Common.Telemetry` logs it): Sentry's Oban integration reports its last attempt (`sentry_report_oban_error?/2`), so sending it here too would report it twice.

Limits: a title is grouped by Sentry as written, so a log message that inlines ids makes one issue per id; log a fixed message and put the ids in a map instead. A message containing `%s` is read by Sentry as an interpolation marker. An error logged outside a request (eg. in a job) has no URL unless its log message carries a `:uri`.

    iex> Bonfire.Common.Errors.sentry_capture("Not found or permitted", nil, nil)
    {:capture_message, ["Not found or permitted", [extra: %{error: "nil", message: "Not found or permitted"}]]}

# `sentry_report_fetch_refused`

Telemetry handler for `[:activity_pub, :fetch, :refused]`: sends the refusals `fetch_refused_sentry_event/1` picks to Sentry. Does nothing when Sentry is not loaded.

# `sentry_report_oban_error?`

Sentry's `should_report_error_callback` for the Oban integration: reports a failing job only on its last attempt, when Oban gives up on it. Earlier attempts are retried, and many of them then succeed.

Sentry calls it with the worker and the job, not the error, so it can't tell one error from another. An expected failure should end the job with `{:cancel, reason}` instead, which Sentry does not report. A job that fails the same way on every attempt reaches Sentry once, after its last attempt.

    iex> Bonfire.Common.Errors.sentry_report_oban_error?(SomeWorker, %{attempt: 1, max_attempts: 3})
    false
    iex> Bonfire.Common.Errors.sentry_report_oban_error?(SomeWorker, %{attempt: 3, max_attempts: 3})
    true

---

*Consult [api-reference.md](api-reference.md) for complete listing*
