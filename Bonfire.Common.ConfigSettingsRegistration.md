# `Bonfire.Common.ConfigSettingsRegistration`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/registration.ex#L2)

Shared functionality for registering configuration and settings keys at compile time.

# `__before_compile__`
*macro* 

Before compile hook to add __bonfire_config_keys__ function.

# `__using__`
*macro* 

Module attribute initialization for config/settings modules.

# `create_registration_map`

Create a registration map based on the specified order of keys.

# `def_declared_macro`
*macro* 

Create a macro that takes a declaration first, then the same arguments as the read macro made by `def_registered_macro/5`: it registers the declaration with the read site, and expands to exactly the same call (the declaration is never passed on at runtime).

# `def_registered_macro`
*macro* 

Create a macro that registers keys and delegates to implementation.

# `register_declaration`

Registers, at compile time, a read site that also declares the setting: as `register_key/6`, plus the declaration (a keyword list of metadata such as `name:`, `category:`, `type:` and `scopes:`), kept as AST so that `l()` strings are translated when they are read, not when they are registered. Returns code to put before the read (`nil` when there's none, see `register_or_quote/2`).

Unlike a bare read, a declaration that cannot be registered is a compile error: a module that only `require`s `Bonfire.Common.Config` or `Bonfire.Common.Settings` has no `@bonfire_config_keys` to collect it, and a lost declaration would leave its key's writes unchecked.

# `register_declaration_only`

Registers a declaration with no read site (see `Bonfire.Common.Settings.declare_key/2`), or a settings category (`type: :category`, see `Bonfire.Common.Settings.declare_settings_category/2`), or an instance settings tab (`type: :instance_tab`, see `Bonfire.Common.Settings.declare_instance_tab/2`). Returns the code to put in the module body (see `register_or_quote/2`).

# `register_key`

Register a key at compile time.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
