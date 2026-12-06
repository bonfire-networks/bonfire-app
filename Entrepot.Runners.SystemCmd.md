# `Entrepot.Runners.SystemCmd`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/runners/system_cmd.ex#L1)

The default `Entrepot.Runner`. It runs the command with `System.cmd/3`, with standard error merged into standard output.

It can not stop a command that runs past the `timeout`: `System.cmd/3` can not be interrupted, and a process that is killed leaves the operating system process running. So this runner ignores the `timeout` and never gives `{:error, :timeout}`. With `Entrepot.Versions.process/3` and `async: true` the version still gives `:timeout` after its time, but the command keeps running until it ends. Use a runner that kills the process if that matters.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
