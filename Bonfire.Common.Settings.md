# `Bonfire.Common.Settings`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/settings.ex#L1)

Helpers to get app/extension settings, or to override a config key.

This module provides functionality for fetching and updating application and extension settings. The process for fetching settings follows a bottom-up system of overrides:

1. **User-specific settings:**
  If `opts` contains `current_user`, settings are fetched from the user's settings.

2. **Account-specific settings:**
  If no settings are found for the user and `opts` contains `current_account`, settings are fetched from the account's settings.

3. **Instance-specific settings:**
   NOTE: Changes to instance settings are stored both in the database and the OTP app config/application environment, and are loaded from the DB into OTP config at app startup by `Bonfire.Common.Settings.LoadInstanceConfig`.

4. **Default OTP config:**
  If no settings are found at the user or account level, instance settings are loaded from OTP application configuration via `Bonfire.Common.Config`.

5. **Default value:**
  If no settings are found in the previous steps, the provided `default` value is returned.

# `can_configure_instance?`

Whether `context` (a socket, assigns, opts, a user or an account) may configure the instance: its account is an instance admin, or its user holds `:configure` on the instance permission list, as a custom instance role can (`can?(_, :configure, :instance)`). It is the check for pages and actions that change the whole instance, and the one instance-scope writes use for keys that declare no `access:` of their own (`check_declared/2`). An account alone, with no user, can only pass as an admin.

Preloads the account's admin flag first: the current-user query doesn't load it, and an unloaded flag reads as "not an admin" (see `Bonfire.UI.Me.Plugs.AdminRequired`).

# `declare_and_get`
*macro* 

Declares a setting where it is read: the first argument is the declaration, then exactly `get/3`'s arguments, and the call reads the value exactly as `get/3` does (the declaration exists only at compile time, in `Bonfire.Common.ConfigSettingsRegistry`).

    Settings.declare_and_get(
      [category: :appearance, name: l("Accent"), scopes: [:user, :instance],
       type: {:enum, ~w(blue ember moss plum ink)}],
      [:ui, :theme, :accent], nil, context
    )

One read site per key declares it; the other reads stay `get/3`. The declaration is metadata (`name:`, `description:`, `category:`, `keywords:`, `placeholder:` for a text, `upload:` for an image, see `Bonfire.UI.Common.DeclaredSettingLive.upload/1`, `order:` for its place among its category's rows, `badge: [value: v, label: l("text")]` for a badge shown while the value is `v` (not a tuple, whose `l/1` the registry can't read), `if: {Module, :fun}`, called with the viewer's context (and the scope shown, as `:settings_scope`), to hide the row from its page and search: it does not refuse a write) plus two rules that `set/2`, `put/3` and `put_raw/3` apply to every write of the key:

  * `type:` - the value type, which a write is cast to and checked against (see `Bonfire.Common.Settings.ValueType`), with `min:` and `max:` where the type takes them. A literal type that isn't one is a compile error. Not to be confused with the read option `type: :secret`, which stays an option of the read.
  * `scopes:` - the scopes the key may be stored at (eg. `[:instance]`, or `[:user, :instance]` for a member setting whose instance value is the default); a write at another scope is refused. `:user` also allows the account scope.

A write that breaks either rule is refused whole, with an `{:error, message}` naming each key. The module must `use Bonfire.Common.Settings`, or this is a compile error.

# `declare_instance_tab`
*macro* 

Declares who may open an instance settings tab (`/settings/instance/<slug>`) that is not a settings category, eg. a management page: `declare_instance_tab(:flags, access: [edit: :mediate])`, with `access:` as a key's (`edit:` and `read:` verbs). Call it in the body of the module that renders the tab, in the extension that owns it. `Bonfire.UI.Me.InstanceSettings.access/2` reads it (through `Bonfire.Common.ConfigSettingsRegistry.instance_tab_access/1`); a tab nobody declared opens with `[edit: :configure]`.

# `declare_key`
*macro* 

Declares a setting that has no static read site (keys built at runtime), with the same declaration as `declare_and_get/4`. Call it in the module body. A `:*` segment stands for any one segment, so one declaration covers eg. every homepage widget: `declare_key([Bonfire.UI.Social.HomeLive, :include, :*], type: :boolean, scopes: [:user, :instance])`. A `:*` can't be the first segment (the first one decides the OTP app). A key declared exactly wins over a wildcard.

# `declare_settings_category`
*macro* 

Declares a settings category, the placement that declarations name with `category:`: `declare_settings_category(:identity, name: l("Identity"), description: l("..."))`. Call it in the module body. `parent:` names the category it sits under (`declare_settings_category(:thread_sorting, name: l("Sorting"), parent: :discussions)`), which makes the categories a tree (`Bonfire.Common.ConfigSettingsRegistry.category_tree/0`); a category with no `parent:` is a root. A category that declarations name but nobody declares gets a label made from its name (see `Bonfire.Common.ConfigSettingsRegistry.category/1`).

`order:` places it among its siblings (lower first, then those without one, by name). Below a page, a category is a headed section of that page unless it is `page: true`. `icon:` is drawn for a root only.

A hand-written tab joins the nav as a link page, declared in the module that renders it: `declare_settings_category(:you_profile, name: l("Profile"), parent: :you, link: "/settings/user/profile", scopes: [:user], order: 1)`. Its slug must differ from the tab's, so that the tab's route still wins. `scopes:` is needed, as it has no keys to show it by; `access:` is as in `declare_instance_tab/2`, and `if:` as for a key.

# `delete`

# `do_get_in`

Retrieves a value from nested data structures using a list of keys.

This function supports various data types and handles errors gracefully:
- For keyword lists, it uses Elixir's built-in `get_in/2` function
- For maps and lists, it uses a custom traversal function `ed/3`
- Falls back to the provided default value when the key path doesn't exist

## Examples

    iex> do_get_in([foo: [bar: "value"]], [:foo, :bar], "default")
    "value"

    iex> do_get_in(%{foo: %{bar: "value"}}, [:foo, :bar], "default")
    "value"

    iex> do_get_in([foo: %{bar: "value"}], [:foo, :bar], "default")
    "value"

    iex> do_get_in(%{foo: [bar: "value"]}, [:foo, :bar], "default")
    "value"

    iex> do_get_in([foo: [bar: "value"]], [:foo, :missing], "default")
    "default"

    iex> do_get_in(%{foo: %{bar: "value"}}, [:foo, :missing], "default")
    "default"

    iex> do_get_in("invalid", [:foo], "default")
    "default"

# `get`
*macro* 

Get settings value for a config key (optionally from a specific OTP app or Bonfire extension)
These two calls have the same result (i.e. specifying a module as the first key will add the OTP app of that module as the first key):
`get([:bonfire_me, Bonfire.Me.Users])`
`get(Bonfire.Me.Users)`

Same with these two (i.e. not specifying a module or app as the first key will default to the main OTP app):
`get([:random_atom, :sub_key])`
`get([:bonfire, :random_atom, :sub_key])`

Retrieves the setting value for a given config key or nested key path.

As explained above, this function checks settings in the following order:
1. **User settings** (if `opts` contains `current_user`).
2. **Account settings** (if `opts` contains `current_account` and no user settings are found).
3. **Instance settings**.
4. **OTP application config (includes compile time and runtime config)**.
5. **Default value** (if no settings are found).

## Examples

    iex> get(:test_key)
    "test_value"

    iex> get([:non_existing_extension, :sub_key])
    nil

    iex> get(:non_existing_key, "default")
    "default"

    > get(:otp_app)
    :bonfire

    > get([:bonfire_common, :otp_app])
    :bonfire

    iex> get([Bonfire.Common.Localise.Cldr, :gettext])
    Bonfire.Common.Localise.Gettext

    > get([:bonfire_common, Bonfire.Common.Localise.Cldr, :gettext])
    Bonfire.Common.Localise.Gettext

## Options
  * `:otp_app` - Optionally specifies the OTP application for which to fetch settings. If none is specified, it will look at the (first) key and check if it references a known OTP application (i.e. an extension) or a module, in which case it will fetch settings from that application. Otherwise it will look in the configured top-level OTP app (see `Config.top_level_otp_app/0`).
  * `:scope` - Optionally defines the scope for settings retrieval (e.g., `:user`, `:account`, or `:instance`).
  * `:default_from_env` - The name of an environment variable (`VAR_FILE` works too) that is the baseline of a declared key: at boot `Bonfire.Common.Settings.LoadInstanceConfig` puts it in the app config, cast to the `type:` the key is declared with, where the config files set nothing, so it is the layer below the instance's stored value. The read itself does not look at the variable, so name it at the read site that declares the key. For a key read with `type: :secret` the variable is read at the read (see `Bonfire.Common.Secret.get_instance/4`).
  * `:track_overrides` - `true` makes `Bonfire.Common.Settings.Baseline` record that the instance overrides the key even when no config file or environment variable set it below (`Baseline.overridden?/2` is then exact for the key; `type: :secret` implies it). Cost: one entry in the baseline store for each such key the instance has stored.
  * `:type` - `:secret` marks the key as a secret, wherever it is read or written: `set/2` and `put/3` encrypt its value with `Bonfire.Common.Vault` (the read-site registry knows the key, see `Bonfire.Common.ConfigSettingsRegistry.secrets/0`), a read of it without `type: :secret` gets the stored ciphertext, and a read with `type: :secret` returns a `Bonfire.Common.Secret` (opened with `Secret.reveal/1` where it is used) holding the most specific value, with where it came from in `Secret.source/1`: the current user's own (`:user`), the instance's stored one (`:instance`), or the layers below: the plain value in the app config, from the config files or the runtime config (`{:default_from_env, var}` when the read names the variable, else `:config`), then the variable itself (`{:default_from_env, var}`). The instance's stored value overwrites the config key in the app config (as ciphertext), and removing it puts the layer below back (see `Bonfire.Common.Settings.Baseline`).

# `instance_granted?`

Whether the user or account of `context` (a socket, assigns or opts) holds `verbs` on the instance permission list (an instance admin holds them all): the check a declared key's `access:` verbs are asked with, on a write and where settings are listed (`Bonfire.Common.ConfigSettingsRegistry.search/3`). `false`, `nil` or `[]` grant nothing, as in `Bonfire.UI.Me.InstanceSettings`.

# `instance_scope`

# `load_instance_settings`

# `put`

Sets a value for a specific key or list of nested keys.

This function updates the configuration with the provided value. You can specify a single key or a list of nested keys.

## Examples

    # when no scope or current_user are passed in opts:
    > put(:some_key, "new_value")
    {:error, "You need to be authenticated to change settings."}

    # when the scope is :instance but an admin isn't passed as current_user in opts:
    > put(:some_key, "new_value", scope: :instance)
    ** (Bonfire.Fail) You do not have permission to change instance settings. Please contact an admin.

    > {:ok, %Bonfire.Data.Identity.Settings{}} = put(:some_key, "new_value", skip_boundary_check: true, scope: :instance)

    > {:ok, %Bonfire.Data.Identity.Settings{}} = put([:top_key, :sub_key], "new_value", skip_boundary_check: true, scope: "instance")

## Options
  * `:otp_app` - Specifies the OTP application for which to set settings. If not specified, it decides where to put it using the same logic as `get/3`.
  * `:scope` - Defines the scope for settings (e.g., `:user`, `:account`, or `:instance`). An object (such as a group) or its id needs a `current_user` that can `:configure` it, or `skip_boundary_check: true`.
  * `:replace` - `true` to replace what is stored at `keys` rather than merge into it. Without it the value is deep-merged, and a stored map (eg. links kept as a name → address object, the config's own shape) wins over a new list. Meant for a list value (eg. a list of maps), which replaces the old one in the app config too; a map or keyword list value is replaced where it's stored, but still merges into the app config until the next restart.

Note: `"__data_type__"` is reserved by `JsonSerde`, so a map key with that name in the value is dropped before storing.

# `put_raw`

...

# `reset_process_overrides`

Clears process-dictionary config/settings overrides (the `Process.put/2` entries that back
`ProcessTree`-based overrides in test/runtime), so a stale process-scoped value can't bleed into
later work via process inheritance (e.g. an override set in a `setup_all` process that test
processes inherit as an ancestor).

Deletes only the bare `:federating` key and list keys whose head atom is in `namespaces` (default:
known Bonfire/AP namespaces) — leaving ExUnit/DBConnection/Sandbox and `$ancestors`/`$callers`
keys untouched. Pass a custom `namespaces` list to extend the set.

# `scope_allowed?`

Whether a declaration's `scopes:` let the key be stored at the kind of scope `kind` (`:user`, `:account`, `:instance`), the rule writes are checked with and settings pages list keys by (`Bonfire.Common.ConfigSettingsRegistry.in_category/3`). An account is the owner of its users, so a setting declared for `:user` may be set for the account too. `nil` (a write with no scope to decide, no user nor account) is allowed: `check_scope/2` refuses it anyway.

# `set`

Sets multiple settings at once.

This function accepts a map or keyword list of settings to be updated. It determines the appropriate scope and updates the settings accordingly.

Note: `"__data_type__"` is reserved by `JsonSerde` to mark atoms, tuples and structs in stored settings. A map key with that name in the given settings (as `put/3` and `set/2` take from the client) is dropped before storing.

## Examples

    > {:ok, %Bonfire.Data.Identity.Settings{}} = set(%{some_key: "value", another_key: "another_value"}, skip_boundary_check: true, scope: :instance)

    > {:ok, %Bonfire.Data.Identity.Settings{}} = set([some_key: "value", another_key: "another_value"], skip_boundary_check: true, scope: "instance")

## Options
  * `:otp_app` - Specifies the OTP application for which to set settings.
  * `:scope` - Defines the scope for settings (e.g., `:user`, `:account`, or `:instance`).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
