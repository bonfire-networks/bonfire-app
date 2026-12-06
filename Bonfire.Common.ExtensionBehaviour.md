# `Bonfire.Common.ExtensionBehaviour`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/extension_behaviours/extension_behaviour.ex#L2)

A Global cache of known Behaviours in Bonfire

Use of the ExtensionBehaviour Service requires declaring `@behaviour Bonfire.Common.ExtensionBehaviour` in your behaviour module. This module will then index those behaviours *and* all the modules that implement those behaviours at app startup.

While this module is a GenServer, it is only responsible for setup
of the cache and then exits with :ignore having done so. It is not
recommended to restart the service as this will lead to a stop the
world garbage collection of all processes and the copying of the
entire cache to each process that has queried it since its last
local garbage collection.

# `modules`

```elixir
@callback modules() :: any()
```

List modules that implement a behaviour

# `adopters_of_behaviour`

Given a behaviour module, filters app modules to only those that implement that behaviour

# `app_started?`

Whether the app is running, as opposed to eg. being compiled.

# `apply_modules`

Note: use `apply_modules_cached/2` instead, as it caches the result.

# `apply_modules_cached`

Runs/applies a given function name on each of a list of given modules, returning a map (listing the modules with their result as value) and vice versa (listing the results as key with their calling module as value). It also caches the result on first run.

The result is what the modules declare, with no check of whether a module is enabled. Extensions are enabled and disabled at runtime (at instance level, and for a single user), so that check belongs where the result is used (see `Bonfire.Common.Extend.module_enabled?/2`): a cached map must not keep whatever the first caller happened to find.

Cached in `:persistent_term`, one term per callback and list of modules, set once and then left alone: replacing or erasing a persistent term triggers a global garbage collection of every process, adding a new one does not. A different list of modules (an extension loaded, a test planting modules) is a different key, so there is nothing to invalidate; the term of a list that is no longer used stays, which is small. The price is that a change to what a callback returns, with the same modules (a code reload in development), is not picked up until restart.

# `apps_to_scan`

# `behaviour_app_modules`

# `behaviour_modules`

# `behaviours`

Returns the cached registry, rebuilding it first if the loaded applications have changed since it was cached.

The registry reflects whatever was reachable when it was populated. Before the app starts that is incidental: `use_modules/0`-style macros expand while compiling, so a snapshot taken then is whatever the first caller happened to trip, and was then reused for the rest of the build. One prod build compiled a router from 11 route modules while the running system reported 17, silently dropping `/messages` among others — even though a scan at that point finds 21.

Two ways it can be stale, hence two checks. Applications may have loaded since, which `apps_changed?/0` catches. Or the scan ran while `Mix.Project.in_project/4` had the code path narrowed to one dependency's own tree, which `Bonfire.Common.ModuleAnalyzer.code_path_changed?/0` catches: everything outside that tree is loaded and listed in its application spec, but cannot be loaded, so it fails every behaviour check and leaves no trace of having been missed.

Both are skipped entirely once the app is running, where the code path and the loaded applications are settled: they cost ~1ms against 0.02µs to read the cache, on a path hit for every module lookup. While compiling it is the other way round, ~1ms against ~80ms to rescan, and buys a rescan only when something actually changed.

# `cached_behaviours`

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `find_adopters_of_behaviours`

# `find_extension_behaviours`

# `modules_pointed_at`

Returns the modules that `behaviour_module`'s declared modules name via `callback`.

Used to infer one behaviour's members from the other two: a context module declaring `schema_module/0` tells us about a schema that may never declare `SchemaModule` itself.

Only the declared list is read, never another behaviour's inferred list, which is what keeps the three `modules_inferred/0` implementations from recursing into each other.

# `populate`

# `start_link`

```elixir
@spec start_link(ignored :: term()) :: GenServer.on_start()
```

Populates the global cache with behaviour data via introspection.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
