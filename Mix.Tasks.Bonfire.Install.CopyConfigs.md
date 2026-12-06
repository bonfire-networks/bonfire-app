# `mix bonfire.install.copy_configs`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/mix_tasks/install/copy_configs.ex#L2)

# `copy_all`

# `copy_for_extensions`

# `igniter`

Usage:
`just mix bonfire.install.copy_configs my_extension`
or
`just mix bonfire.install.copy_configs` 

NOTE: if you don't specify what extension(s) to include, it will automatically include all extensions which:
- start with `bonfire_`
- and are included in the top-level app (not dependencies of dependencies)

Optional args:

--force (to not ask for confirmation before copying, or to overwrite existing config files - only applies when not using Igniter)
--from config (to change the source repo paths, relative to each extension path)
--to config/ (to change the target repo path (defaults to current flavour's configs) relative to working directory)

# `igniter_with_argv`

# `simple_copy`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
