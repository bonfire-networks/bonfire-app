# `Entrepot.Runner`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/runner.ex#L1)

Runs a command for `Entrepot.Transform`, and gives what it printed.

A runner is a module that implements this behaviour. `Entrepot.Runners.SystemCmd` is the default. A runner decides how the command is started, and so whether it can stop the command when it runs past the timeout: `System.cmd/3` can not, but a runner built on a library that kills the operating system process can.

Set the runner with the `runner` option of `Entrepot.Transform.apply/4` and `Entrepot.Versions.process/3`, or for all calls:

    config :entrepot, :runner, MyApp.MyRunner

## The callback

`run(command, args, opts)` runs the `command` (the name of an executable) with a list of `args`, with standard error merged into standard output. It gives one of these.

  * `{:ok, output}`: the command exited with status 0.
  * `{:error, {:exit_status, status, output}}`: it exited with another status. The `output` is cut to its last `error_lines` lines.
  * `{:error, :timeout}`: it ran past the `timeout` and was stopped.

The `opts` hold at least these.

  * `timeout` - the milliseconds the command has, or `nil` for no limit.
  * `error_lines` - how many of the last lines of the output to keep when the command fails, or `:infinity` to keep all of it.

A runner can call `result/3` to build the first two results, so the cut of the output is the same for every runner.

# `result`

```elixir
@type result() ::
  {:ok, binary()}
  | {:error, {:exit_status, integer(), binary()}}
  | {:error, :timeout}
```

# `run`

```elixir
@callback run(command :: binary(), args :: [binary()], opts :: keyword()) :: result()
```

# `result`

```elixir
@spec result(binary(), integer(), keyword()) :: result()
```

Gives `{:ok, output}` for the exit status 0, and `{:error, {:exit_status, status, output}}` for any other, with the `output` cut to the last `error_lines` lines of `opts` (10 by default).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
