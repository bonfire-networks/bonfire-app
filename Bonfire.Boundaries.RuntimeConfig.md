# `Bonfire.Boundaries.RuntimeConfig`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/runtime_config.ex#L1)

# `config`

NOTE: you can override this default config in your app's runtime.exs, by placing similarly-named config keys below the `Bonfire.Common.Config.LoadExtensionsConfig.load_configs` line

# `config_module`

# `declared_verbs`

Every verb this instance knows, before an instance's own config has a say.

A function rather than a literal inside `config/0` so that it can be read while the extensions compile, which is when `Bonfire.Social.Localise` has to register each verb's name and past tense for gettext. `config/0` only runs at boot, far too late for the extractor, so a verb reachable only through `:bonfire, :verbs` would read as English in every locale with nothing failing. `Bonfire.Social.Activities.all_verb_names/0` reads the config first and falls back to this, so an instance can still add or rename a verb.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
