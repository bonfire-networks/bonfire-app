# `Bonfire.Common.MemoryMonitor`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/memory_monitor.ex#L1)

This module implements a GenServer that monitors the memory usage of a process.
It periodically checks the memory consumption.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `get_memory_usage`

# `handle_info`

Handles incoming messages to the GenServer.
  - `:check` - Performs memory usage checks on the monitored process

# `start_link`

Starts the MemoryMonitor process linked to the caller process with given options.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
