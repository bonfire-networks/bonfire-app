# `Bonfire.Common.SettingsHookModule`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/extension_behaviours/settings_hook_module.ex#L2)

A global registry of modules that follow a setting: they process its stored value when it is read (`settings_loaded/2`), and they react when it is written at instance scope (`settings_set/2`). A module implements either callback, or both, besides `settings_hook_paths/0`.

A setting's meaning belongs to the extension that owns it: the compiled pattern behind a user's filtered keywords is `bonfire_boundaries`'. `Bonfire.Common.Settings` cannot name that extension, which depends on it, so each module declares the paths it follows here instead, and `Settings` asks this registry. Same reasoning as `Bonfire.Common.FeedFilterModule`.

## Read: `settings_loaded/2`

A hook receives the stored value at one of its paths and returns the value to use in its place. It runs on a copy of the stored data, on every read of that path's otp_app (the first element of the path), so it must be cheap: cache anything expensive, keyed by the value. Nothing a hook returns is written back to the database, so it may hold data that cannot be serialised, such as a compiled pattern.

Several modules may declare the same path. They run in module-name order, each receiving the previous one's result.

## Write: `settings_set/2`

Called after an instance setting was written (`Bonfire.Common.Settings.set/2`, `put/3` and `delete/2`, at instance scope), with the value written at one of the module's paths, or `nil` when the setting was deleted. An example: the Stripe extension makes or deletes a webhook endpoint when its Connect switch is written. It runs after the write, so it cannot refuse it: whatever it returns is ignored, and a failure is its to log (one that is raised is logged here, and the write stays). It is not called for a write at another scope, and the write was already checked, so a hook needs no check of its own.

## Cost

Each runner skips the modules that do not export the callback it runs, so a module with only `settings_set/2` is never called on a read, and one with only `settings_loaded/2` never on a write. Which modules export which callback is worked out once per list of modules and kept in `:persistent_term` (see `hooks/1`), so a read costs the lookup of the otp_app's entry, and a write costs one lookup, and a walk of the written settings for each path of an app that is in them.

## Not moved yet

`Bonfire.Common.Settings` still has hard-coded clauses that react to a write (in `set_with_hooks`): the instance's undiscoverable users setting, `Bonfire.Common.ObanPresets`, `Bonfire.Common.Settings.Calm.InstanceTuning` and `Bonfire.Common.Localise.Cldr`. They are candidates to become modules of this behaviour (`settings_set/2`), and have not been moved.

# `settings_hook_paths`

```elixir
@callback settings_hook_paths() :: [[atom()]]
```

The settings paths this module follows, each starting with the otp_app, eg. `[[:activity_pub, :mrf_keyword]]`

# `settings_loaded`
*optional* 

```elixir
@callback settings_loaded(path :: [atom()], value :: any()) :: any()
```

Returns the value to use in place of the `value` stored at `path` (one of the paths declared by `settings_hook_paths/0`), when it is read.

# `settings_set`
*optional* 

```elixir
@callback settings_set(path :: [atom()], value :: any()) :: any()
```

Called after the instance setting at `path` (one of the paths declared by `settings_hook_paths/0`) was written, with the value written, or `nil` when it was deleted.

# `apply_hooks`

Runs the read hooks of one otp_app, or of every app when `otp_app` is `nil`, over a map of settings, and returns the processed copy.

A read for an app with no hooks costs a lookup in the cached table (see `hooks/1`).

# `apply_set_hooks`

Calls the write hooks whose path is in the written settings (a map or a keyword list, as `Settings` was given them). Cost: a lookup in the cached table, and a walk of the written settings for each path of an app that is in them.

# `hooks`

```elixir
@spec hooks(:settings_loaded | :settings_set) :: %{
  required(atom()) =&gt; [{[atom()], module()}]
}
```

The `{path, module}` pairs of the registered modules that export `callback` (`:settings_loaded`, the default, or `:settings_set`), grouped by otp_app and in the order they run.

The paths come from `ExtensionBehaviour.apply_modules_cached/2`, which keeps what the modules declare (enabled or not) and rebuilds when the list of modules changes. Which modules export the callback is kept the same way, in one `:persistent_term` per callback and list of modules, set once: adding a term does not trigger the global garbage collection that replacing one does, and a different list of modules is a different key. The price is that a code reload which adds or removes the callback, with the same modules, is not picked up until restart.

# `modules`

```elixir
@spec modules() :: [atom()]
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
