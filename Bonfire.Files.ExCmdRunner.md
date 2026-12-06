# `Bonfire.Files.ExCmdRunner`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/ex_cmd_runner.ex#L1)

The `Entrepot.Runner` of Bonfire. It runs a command with `ExCmd`, in a task, with standard error merged into standard output.

Past the `timeout` the task is killed, and `ExCmd` then kills the operating system process of the command (with SIGKILL after 1 second), so a tool such as `ffmpeg` does not keep running. It kills the process of the command itself, not the processes that the command started.

It is set as the runner of Entrepot in the config of this extension.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
