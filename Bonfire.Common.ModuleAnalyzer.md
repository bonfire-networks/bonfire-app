# `Bonfire.Common.ModuleAnalyzer`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/module_analyzer.ex#L2)

Common functionality for analyzing the codebase.

This module provides the core functionality for scanning and analyzing modules across Bonfire applications, serving as a foundation for both the `ExtensionBehaviour` registry and the `ConfigSettingsRegistry`.

A scan is only as complete as the code path it runs under, which during compilation is whatever the dependency being compiled declares: `Mix.Project.in_project/4` narrows it per dependency, so an extension outside that dependency's tree has its applications loaded and its modules listed in its spec, yet cannot be loaded, and so fails every behaviour check silently. Cache that scan and the rest of the build inherits it. A newly added extension's routes went missing from the compiled router exactly this way, since `use_modules` expands at compile time against whatever the registry holds by then.

Hence `code_path_changed?/0`, which callers pair with their own staleness checks: a scan taken under a narrower code path than the current one has to be redone, and by the time the app itself compiles the path is complete.

# `app_modules_to_scan`

Get all modules from Bonfire-related applications.

Returns a list of tuples {app_name, [module_list]}

# `apps_to_scan`

Get all Bonfire-related applications based on name pattern.

# `code_path_changed?`

Whether the build's code path has grown since the scan that is currently cached.

Always false once the app is running, and in a release, neither of which has a build directory that can change under them.

# `extract_from_modules`

Extract module info based on a custom extractor function.

The extractor should be a function that takes a module and returns
a list of extracted data items or an empty list if nothing is found.

# `filter_modules`

Filter modules based on a predicate function.

The predicate should be a function that takes a module and returns true/false.

# `module_uses_module?`

Check if a module uses a particular module (via import, alias, or direct calls).

This implementation analyzes the module's abstract code to detect imports,
aliases, and module references.

# `modules_only`

Flatten a hierarchical structure into a list.

# `populate_registry`

Helper to run a GenServer that populates a persistent term cache.

This is a common pattern for both registries.

# `record_code_path`

Records the code path a scan was taken under, so `code_path_changed?/0` can tell when it no longer holds.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
