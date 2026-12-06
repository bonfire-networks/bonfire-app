# `mix bonfire.settings.gaps`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/mix_tasks/settings/gaps.ex#L2)

Builds `Bonfire.Common.ConfigSettingsRegistry` from the compiled code and reports:

  * how many keys are declared (`declare_and_get/4`, `Settings.declare_key/2`), opted out (`declare: false` at a read site), and undeclared: the gaps, every key read with `Config` or `Settings` that nobody declares
  * the registry's warnings, by kind (duplicate or conflicting declarations, unknown types, default drift)

## Usage

    just mix bonfire.settings.gaps
    just mix bonfire.settings.gaps --list
    just mix bonfire.settings.gaps --strict

## Options

  * `--list` - print every undeclared key, and every warning, not only the counts.
  * `--strict` - exit with an error when a declaration is duplicated, conflicts with a `declare: false` opt-out, or can't be enforced (see `ConfigSettingsRegistry.strict_warnings/0`), for CI. Undeclared keys and default drift are reported, not an error.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
