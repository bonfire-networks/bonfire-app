# `mix bonfire.settings.locate`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/mix_tasks/settings/locate.ex#L2)

Prints where a key is declared (with its declaration) and every place it is read, from `Bonfire.Common.ConfigSettingsRegistry`. The key is given as Elixir terms, and is normalised as reads resolve it (`Bonfire.Common.Config.keys_tree/1`), so `[:ui, :theme, :accent]` finds `[:bonfire, :ui, :theme, :accent]`.

## Usage

    just mix bonfire.settings.locate "[:ui, :theme, :accent]"

---

*Consult [api-reference.md](api-reference.md) for complete listing*
