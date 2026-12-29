# `Bonfire.Common.Extend`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/extend.ex#L1)

Helpers for using and managing the extensibility of Bonfire, such as checking if a module or extension is enabled or hot-swapped, or loading code or docs. See also `Bonfire.Common.Extensions`.

# `application_for_module`

Retrieves the OTP application associated with a given module.

## Examples

    iex> application_for_module(Bonfire.Common)
    :bonfire_common

    iex> application_for_module(SomeUnknownModule)
    nil

# `beam_file_from_object_code`

Retrieves the beam file path from the object code of a module.

## Examples

    > beam_file_from_object_code(Bonfire.Common)
    "/path/ebin/Elixir.Bonfire.Common.beam"

# `cached_loaded_applications_map`

Returns the cached list of loaded applications, or nil if none was recorded, unlike `loaded_applications_map/1` which falls back to reading them.

# `called_by_mix_task?`

Whether the current process is running the code of a Mix task.

Not true for the app or the tests under `mix phx.server` or `mix test`, as they run in other processes.

Limitations: the VM only keeps the last few calls (8 by default), so a task further up than that isn't seen, nor is one that called this from a process it started.

## Examples

    iex> called_by_mix_task?()
    false

# `clear_modularity_cache`

Clears all Process-level modularity cache entries.

# `clear_modularity_cache`

Clears the Process-level modularity cache for a specific module or extension, for every scope.

# `compiling?`

Whether the current process is compiling modules, eg. in a module's body or a macro.

Also true for `.exs` files loaded as scripts, such as tests, for which `Code.can_await_module_compilation?/0` is false: that relies on a key that Elixir's compiler sets, which isn't a public API.

## Examples

    iex> compiling?()
    false

# `deps_tree`

# `deps_tree_flat`

# `disabled_value?`

Checks if a value indicates that a module or extension is disabled.

## Examples

    iex> disabled_value?(:disabled)
    true

    iex> disabled_value?(false)
    true

    iex> disabled_value?(nil)
    false

    iex> disabled_value?(disabled: true)
    true

# `enabled_value?`

Checks if a value explicitly indicates that a module or extension is enabled.

Note this is *not* simply the inverse of `disabled_value?/1`: a `nil` value means
"not configured" (i.e. enabled by default) rather than an explicit enable flag, and a
swapped-in replacement module is not a plain enable flag either. This only matches the
explicit on switches (`true`, `:enable`/`:enabled`, and their `{key, true}`/`[key: true]` forms).

## Examples

    iex> enabled_value?(:enabled)
    true

    iex> enabled_value?(true)
    true

    iex> enabled_value?(enabled: true)
    true

    iex> enabled_value?(nil)
    false

    iex> enabled_value?(false)
    false

    iex> enabled_value?(SomeReplacementModule)
    false

# `extend_module`
*macro* 

Extend a module by defining `defdelegate` and `defoverridable` for all functions from the source module in the current module.

## Examples

    > import Bonfire.Common.Extend
    > extend_module Common.Text

# `extend_struct`
*macro* 

# `extension_enabled?`

Checks if an Elixir module or extension/OTP app is present and not disabled.

For modules, checks also that the extension/OTP app it belongs is not disabled.

## Examples

    iex> extension_enabled?(Bonfire.Common)
    true

    iex> extension_enabled?(:bonfire_common)
    true

    iex> extension_enabled?(SomeOtherModule)
    false

    iex> extension_enabled?(:non_existent_extension)
    false

# `extension_loaded?`

Whether an Elixir module or extension / OTP app is present

# `fetch_docs_as_markdown`

```elixir
@spec fetch_docs_as_markdown(module()) :: nil | binary()
```

Fetches the `@moduledoc` of a module as a markdown string.

## Examples

    > fetch_docs_as_markdown(SomeModule)
    "This is the moduledoc for SomeModule"

# `fetch_docs_as_markdown`

```elixir
@spec fetch_docs_as_markdown(module(), fun()) :: nil | binary()
```

Fetches `module`.`function`'s @doc as a markdown string

# `file_code`

Retrieves the content of a code file.

## Examples

    > file_code("mix.ex")
    "defmodule ... end"

# `function_ast`

Retrieves the AST of a specific function from a module.

## Examples

    > function_ast(Bonfire.Common, :some_function)
    [{:def, [...], [...]}, ...]

# `function_code`

Retrieves the code of a specific function from a module.

## Examples

    > function_code(Bonfire.Common, :some_function)
    "def some_function do ... end"

# `function_line_number`

Returns the line number of the first line where a function is defined in a module.

## Examples

    > function_line_number(Bonfire.Common, :some_function)
    10

# `function_line_numbers`

Return the numbers (as a tuple) of the first and last lines of a function's definition in a module

## Examples

    > function_line_numbers(Bonfire.Common, :some_function)
    {10, 20}

# `generate_reverse_router!`

Generates an updated reverse router based on enabled/disabled extensions.

## Examples

    > generate_reverse_router!()
    :ok

# `has_extension_config?`

Checks whether an Elixir module or extension / OTP app has any configuration available.

# `import_if_enabled`
*macro* 

Conditionally imports a module if it's enabled, with an optional fallback.

## Examples

    defmodule MyModule do
      import_if_enabled SomeExtension
      # or
      import_if_enabled SomeExtension, [], FallbackModule
    end

# `inject_function`

Copies the code defining a function from its original module to a target module.

The target module can be specified, otherwise, the function will be injected into a default extension module.

## Examples

    iex> inject_function(Common.TextExtended, :blank?)

# `invalidate_loaded_applications`

Forgets any cached list of loaded applications, so the next read reflects what is actually loaded.

Called by `Bonfire.Common.ExtensionBehaviour.populate/0`, which caches this list while scanning and would otherwise rescan the very same stale list it is trying to replace.

# `kill_processes_started_by`

Kills every process that was started by one of the given modules, returning how many.

Matches on the module that started each process rather than on links or supervision, so a process orphaned from whatever spawned it is caught too.

## Examples

    iex> kill_processes_started_by([Not.A.Real.Module])
    0

# `known_extension?`

Whether `module_or_otp_app` names a Bonfire extension / OTP app that this flavour knows about, even one not compiled into the current build.

Backed by the curated `known_extension_names` list (the aggregate of `deps_prefixes` in the top-level `mix.exs`, threaded to runtime via `Bonfire.Application.project`). This is how `maybe_extension_loaded!/1` recognises an extension by name when its app isn't loaded, so config keyed on that app still resolves to it rather than nesting under the top-level app. NOT exhaustive: only names listed in some `deps_prefixes` group are covered.

# `known_extensions`

The list of known extension / app names as strings (see `known_extension?/1`).

# `loaded_applications_map`

Returns a map of loaded applications with their versions and descriptions.

## Examples

    iex> %{bonfire_common: {_version, _description} } = loaded_applications_map()

# `loaded_applications_names`

Returns a map of loaded applications names as keys.

## Examples

    iex> %{bonfire_common: _} = loaded_applications_names()
    

# `macro_inspect`

Inspects a macro by expanding it and converting it to a string.

## Examples

    iex> macro_inspect(fn -> quote do: 1 + 1 end)
    "1 + 1"

# `maybe_extension_loaded`

Returns the OTP app name for a module or extension.

## Examples

    iex> maybe_extension_loaded(Bonfire.Common)
    :bonfire_common

    iex> maybe_extension_loaded(:bonfire_common)
    :bonfire_common

    iex> maybe_extension_loaded(:non_existent_app)
    :non_existent_app

# `maybe_extension_loaded!`

Returns the OTP app name for a module or extension if available, and nil otherwise.

## Examples

    iex> maybe_extension_loaded!(Bonfire.Common)
    :bonfire_common

    iex> maybe_extension_loaded!(:non_existent_app)
    nil

# `maybe_module`

Given an Elixir module, returns the module if available and not disabled, or its replacement if configured.

Checks both that module and the extension / OTP app it belongs to are available *and* not disabled (eg. by configuring something like `config :bonfire_common, Bonfire.Common.Text, modularity: :disabled`)

Important note: you should make sure to use the returned module after calling this function, as it can be different from the one you intended to call, as this allows for swapping out modules in config or user settings (eg. by configuring something like `config :bonfire_common, Bonfire.Common.Text, modularity: MyCustomExtension.Text`) 

## Examples

    iex> maybe_module(Bonfire.Common)
    Bonfire.Common

    iex> maybe_module(nil)
    nil

# `maybe_module!`

Returns the module if it is present and not disabled; raises an error if the module is disabled and no replacement is configured.

## Examples

    iex> maybe_module!(Bonfire.Common)
    Bonfire.Common

    iex> maybe_module!(SomeDisabledModule)
    ** (RuntimeError) Module Elixir.SomeDisabledModule is disabled and no replacement was configured

# `maybe_module_loaded`

Checks if a module exists and returns it, otherwise returns nil.

## Examples

    iex> maybe_module_loaded(Bonfire.Common)
    Bonfire.Common

    iex> maybe_module_loaded(NonExistentModule)
    nil

# `maybe_schema_or_pointer`

Returns the given schema module if it exists, otherwise returns `Needle.Pointer`.

## Examples

    > maybe_schema_or_pointer(SomeSchema)
    SomeSchema

    iex> maybe_schema_or_pointer(NonExistentSchema)
    Needle.Pointer

# `module_ast_normalize`

Normalizes the AST of a module for use.

## Examples

    > module_ast_normalize(Bonfire.Common, ast)

# `module_available?`

Checks if an Elixir module exists and is loaded and that it (or the extension/OTP app it belongs to) is not disabled. 

## Examples

    iex> module_available?(Bonfire.Common)
    true

    iex> module_available?(SomeOtherModule)
    false

# `module_beam_code`

Re-creates a module's code from compiled Beam artifacts.

## Examples

    iex> {:ok, _} = module_beam_code(Bonfire.Common)

# `module_behaviour?`

Checks if a module implements a specific behaviour.

## Examples

    > module_behaviour?(MyModule, SomeBehaviour)
    true

# `module_behaviours`

Returns a list of behaviours implemented by a module.

## Examples

    > module_behaviours(MyModule)
    [SomeBehaviour, AnotherBehaviour]

# `module_code`

Retrieves the code of a module from the source.

## Examples

    > module_code(Bonfire.Common)
    "defmodule Bonfire.Common do ... end"

# `module_code_from_ast`

Retrieves the code of a module from its AST (Abstract Syntax Tree).

## Examples

    > module_code_from_ast(Bonfire.Common, ast)
    "defmodule Bonfire.Common do ... end"

# `module_code_from_object_code`

Retrieves the code of a module from its object code.

## Examples

    > module_code_from_object_code(Bonfire.Common)
    "defmodule Bonfire.Common do ... end"

# `module_enabled?`

Checks if an Elixir module or the extension/OTP app it belongs to is available and not disabled. 

## Examples

    iex> module_enabled?(Bonfire.Common)
    true

    iex> module_enabled?(SomeDisabledModule)
    false

# `module_exists?`

Checks if an Elixir module exists and can be loaded.

## Examples

    iex> module_exists?(Bonfire.Common)
    true

    iex> module_exists?(SomeOtherModule)
    false

# `module_file`

Retrieves the file path of the module's source file.

## Examples

    > module_file(Bonfire.Common)
    "/path/lib/common.ex"

# `module_file_code`

Retrieves the source code of a module.

## Examples

    > module_file_code(Bonfire.Common)
    "defmodule Bonfire.Common do ... end"

# `module_file_from_object_code`

Retrieves the file path of a module from its object code.

## Examples

    > module_file_from_object_code(Bonfire.Common)

# `module_not_disabled?`

Checks if an Elixir module exists and that it (or the extension/OTP app it belongs to) is not disabled. 

## Examples

    iex> module_enabled?(Bonfire.Common)
    true

    iex> module_enabled?(SomeDisabledModule)
    false

# `module_object_byte_code`

Retrieves the bytecode of a module's object code.

## Examples

    > module_object_byte_code(Bonfire.Common)
    <<...>>

# `module_object_code_tuple`

Retrieves the object code tuple for a module.

## Examples

    iex> {Bonfire.Common, _bytecode, _path} = module_object_code_tuple(Bonfire.Common)

# `prettify_ast`

Prettify AST expressions for better readability.
When storing module references, converts them to a string representation.

# `project_metadata`

# `purge_modules`

Removes the given modules from the running VM, and ends the processes that were running them.

Two steps, because neither catches everything on its own. `:code.purge/1` terminates processes with the code *on their stack*, which is a process caught mid-call, so `kill_processes_started_by/1` follows it to catch the idle ones, a parked `GenServer` holds its callback module as data rather than as a stack frame, so the purge walks straight past it.

Only durable in **embedded** code-loading mode, ie. in a release. In `:interactive` mode (dev/test) a purged module is reloaded from disk the next time it is called, so treat this as ending what is running rather than as making code unavailable.

## Examples

    iex> purge_modules([Not.A.Real.Module])
    :ok

# `quoted_import_if_enabled`

# `quoted_require_if_enabled`

# `quoted_use_if_enabled`

# `quoted_use_many_if_enabled`

# `require_if_enabled`
*macro* 

Conditionally requires a module if it's enabled, with an optional fallback.

## Examples

    defmodule MyModule do
      require_if_enabled SomeExtension
      # or
      require_if_enabled SomeExtension, [], FallbackModule
    end

# `reset_modularity_cache`

Clears the Process-level modularity cache for a module/extension after its modularity changed, so the next lookup reads the new value in its own scope.

# `return_file`

Returns a string given raw code data.

# `simplify_ast`

Simplify info in AST to make them more human-readable.
Removes meta information and converts module AST to simple atoms.

# `tar_file_code`

Retrieves the content of a code file within the source code tar file (available in Bonfire prod releases).

## Examples

    > tar_file_code("/mix.exs")
    "defmodule ... end"

# `uncached_loaded_applications_map`

Reads the loaded applications directly, ignoring any cached list. Used to check whether the app set has changed since it was cached.

# `use_if_enabled`
*macro* 

Conditionally uses a module if it's enabled, with an optional fallback.

## Examples

    defmodule MyModule do
      use_if_enabled SomeExtension
      # or
      use_if_enabled SomeExtension, [], FallbackModule
    end

# `use_many_if_enabled`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
