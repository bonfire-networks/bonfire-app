# `Untangle`
[🔗](https://github.com/bonfire-networks/untangle/blob/main/lib/untangle.ex#L1)

Logging/inspecting data, and timing functions, with code location information.

## Logging/inspecting
`Untangle` provides alternatives for `IO.inspect` and the macros in Elixir's `Logger` to output code location information. It also provides a polyfill for `dbg` which was introduce in Elixir 1.14

![screenshot](priv/screenshot.png "Screenshot showing sample logs (shown when running the library tests)")

The first argument is `inspect`ed and the second argument (if provided) is used as a label:

```
> import Untangle
Untangle
> debug(:no, "the answer is") # log at debug
11:19:09.915 [debug] [iex:2] the answer is: :no
:no
> dump(%{a: :map}, "it") # inspect something on stdout
[iex:3] it: %{a: :map}
%{a: :map}
```

When used in a code file, the location information becomes more useful, e.g.:

```
[lib/test_untangle.ex:15@Test.Untangle.example/2] Here's an empty list: []
```

You may also notice from the iex output that it returns its first argument. This makes it ideal for inserting into a pipeline for debugging purposes:

```elixir
do_something()
|> debug("output of do_something/0")
```

When you are done debugging something, the location of the debug statement is already in the output so you know where to remove it, comment it out, or simply change `warn` or `info` for `debug` if you only need it during development :-)

## Timing functions
You can decorate functions to measure and log their execution time:

```
use Untangle

@decorate time()
def fun(), do: :stuff
```

will output something like `[info] Time to run MyModule.fun/0: 1 ms`

## Installation

If [available in Hex](https://hex.pm/docs/publish), the package can be installed by adding `untangle` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:untangle, "~> 0.5"}
  ]
end
```

and adding some config:

```elixir
config :untangle, 
  env: config_env()
```

# Configure as default `dbg/2` handler

## In config/config.exs
`config :elixir, :dbg_callback, {Untangle, :custom_dbg, []}`

# Docs

The docs can be found at [https://hexdocs.pm/untangle](https://hexdocs.pm/untangle).

## Copyright and License

Copyright (c) 2022 Bonfire contributors

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

   http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

# `custom_dbg`

Custom backend for `Kernel.dbg/2`.
This function provides a backend for `Kernel.dbg/2`.
This function:
  * may log or print information about the given `env`
  * may log or print information about `code` and its returned value (using `opts` to inspect terms)
  * returns the value returned by evaluating `code`

# `cwd`

The working directory, looked up once per node.

`Path.relative_to_cwd/1` calls `File.cwd()`, which is a `GenServer.call` to the single global `:file_server_2`. Formatting a stacktrace touches this once per frame, so a node logging errors in a loop serialises every one of those calls through one mailbox. A release's working directory cannot change under it, so the answer is cached.

# `debug`
*macro* 

Like `dump`, but for logging at debug level. A literal `fn -> ... end` as first argument is only called when the level is enabled, so the work it does is skipped otherwise; it returns the value only when logging (else the fn itself), so use it as a statement, not mid-pipe.

# `dump`
*macro* 

IO.inspect but outputs to Logger with position information, an optional label and configured not to truncate output too much.

# `err`

Logs or raises errors based on environment.

The `:untangle, :env` config picks the behaviour at compile time:
- In test: prints a warning and raises the message as a `RuntimeError`. After `Process.put(:untangle_err, :flag)`, that process gets the last behaviour below instead, to test what happens after the error, and the messages are kept, latest first, in `Process.get(:untangle_flagged)`
- In dev: prints a warning and returns an error tuple wrapping the data
- Otherwise: logs at error level and returns an error tuple, like `error/3`

## Examples

These run with `:env` unset, so they show the last behaviour:

    iex> err("error message")
    {:error, "error message"}

    iex> err(%{key: "value"})
    {:error, "An error occurred"}

    iex> err(%{key: "value"}, "Custom error message")
    {:error, "Custom error message"}

# `err`

# `error`
*macro* 

Similar to `dump`, but for logging at error level, and returns an error tuple:
- an error tuple with the label, if any
- an error tuple with the passed value otherwise

  iex> error(:value)
  ### [error] :value
  {:error, :value}

  iex> error({:error, :value})
  ### [error] :value
  {:error, :value}

  iex> error(:value, "with label")
  ### [error] with label: :value
  {:error, "with label"}

  iex> error({:error, :value}, "with label")
  ### [error] with label: :value
  {:error, "with label"}

# `format_application_location`

# `format_location`

# `format_mfa`

Formats a module, function and arity as shown in stacktraces. The arity may also be the list of arguments a call was made with, as in the frame that raised.

An anonymous function reads as "anonymous fn/arity in Module.fun/arity", rather than the compiler's `-fun/arity-fun-count-`.

Arguments are inspected within the log's `:truncate` budget and sliced to a quarter of it. The frame that raised carries its arguments, and one of them (a whole LiveView socket) could otherwise fill the budget by itself and cut off every frame after it. The exception's banner keeps up to half the budget, and the frames after this one need the rest.

## Examples

    iex> Untangle.format_mfa(Foo, :bar, 1)
    "Foo.bar/1"

    iex> Untangle.format_mfa(Foo, :bar, [])
    "Foo.bar()"

    iex> Untangle.format_mfa(Foo, :bar, [1, :two])
    "Foo.bar(1, :two)"

# `format_stacktrace`

```elixir
@spec format_stacktrace(Exception.stacktrace() | nil, keyword()) :: String.t()
```

Formats the stacktrace.

A stacktrace must be given as an argument. If not, the stacktrace
is retrieved from `Process.info/2`.

Options, for a caller showing it somewhere other than a log (such as an in-app error page):
- `:indent`, put before each frame (default four spaces, the log's layout)
- `:link_to_code`, a `fn text, module_name, fun_name -> text end` wrapping each frame's location, e.g. in a link to its source
- `:entry_max_length`, a cap on each frame's length

# `format_stacktrace_entry`

```elixir
@spec format_stacktrace_entry(Exception.stacktrace_entry(), keyword()) :: String.t()
```

Receives a stacktrace entry and formats it into a string, taking the options `format_stacktrace/2` does.

## Examples

    iex> Untangle.format_stacktrace_entry({Foo, :bar, 1, [file: ~c"lib/foo.ex", line: 42]})
    "Foo.bar/1 @ lib/foo.ex:42"

# `format_stacktrace_label`

# `format_stacktrace_sliced`

# `get_current_stacktrace`

# `info`
*macro* 

Like `dump`, but for logging at info level. A literal `fn -> ... end` as first argument is only called when the level is enabled, so the work it does is skipped otherwise; it returns the value only when logging (else the fn itself), so use it as a statement, not mid-pipe.

# `io_inspect`

Like `IO.inspect/2`, but accepts a string as second argument and does not truncate the output

# `io_inspect`

# `log_enabled?`

Whether a message at `level` would actually be logged (vs discarded by the current minimum level). Use to skip expensive work that only feeds a log line.

# `log_or_flood`

# `log_truncate_limit`

The configured Logger `:truncate` limit (bytes) beyond which log messages get cut off. Returns `:infinity` when truncation is disabled.

# `maybe_dbg`
*macro* 

Like `debug`, but will do nothing unless the `:debug` option is truthy

# `maybe_info`
*macro* 

Like `maybe_dbg`, but requires the `:verbose` option to be set. Intended for large outputs.

# `module_name`

# `notice`
*macro* 

Like `warn`, but for logging at notice level, e.g. for warnings meant for developers which a production log level should filter out. A literal `fn -> ... end` as first argument is only called when the level is enabled, so the work it does is skipped otherwise; it returns the value only when logging (else the fn itself), so use it as a statement, not mid-pipe.

# `slice_to_log_limit`

Slice `string` so it fits within the Logger `:truncate` budget (keeping the head), so the useful part survives rather than being cut off mid-message. Pass `reserved` to leave room for other parts of the same log line, e.g. slice a huge exception banner while reserving space for the stacktrace
that follows it.

# `smart`
*macro* 

Tries to 'do what i mean'. Requires the `debug` option to be set regardless. If `verbose` is also
set, will inspect else will attempt to print some (hopefully smaller) type-dependent summary of
the data (list length, map keys).

# `to_io?`

# `warn`
*macro* 

Like `dump`, but for logging at warn level. A literal `fn -> ... end` as first argument is only called when the level is enabled, so the work it does is skipped otherwise; it returns the value only when logging (else the fn itself), so use it as a statement, not mid-pipe.

# `warner`

# `warner`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
