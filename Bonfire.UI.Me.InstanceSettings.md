# `Bonfire.UI.Me.InstanceSettings`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/instance_settings.ex#L1)

Who may open each tab of the instance settings (`/settings/instance/<tab>`), and whether they may change it or only look.

Each extension declares the tabs it renders in its own `RuntimeConfig`, as a keyword list under `config :bonfire_ui_me, Bonfire.UI.Me.InstanceSettings, tabs: [...]`, so the lists from every extension merge into one:

    tabs: [
      blocks_import: [access: [edit: :block, read: :mediate]]
    ]

A verb is anything `Bonfire.Boundaries.can?/3` takes: a verb, a list (all of them) or `{:any, verbs}`. `false` grants nothing, so a flavour can switch off a read-only view (`tabs: [blocks_import: [access: [read: false]]]`). A tab that is a declared settings category (a generated page) opens by its keys' own `access:`, aggregated when the registry is built (`Bonfire.Common.ConfigSettingsRegistry.category_access/1`); a tab declared with `Bonfire.Common.Settings.declare_instance_tab/2` on its own module opens by that declaration, before any row. Any other tab nobody declared falls back to `default_access:`, and to `[edit: :configure]` when that isn't set either.

The page, both navs and the user menu read this. The writes check their own verbs too: `Bonfire.Common.Settings` each key's `access:` `edit:` verb (`:configure` for a key without one), and each component's handler its own.

See `team-docs/plans/instance-settings-access.md`.

# `access`

`:edit` when `context` (a socket, assigns or a user) may change the instance settings tab `tab`, `:read` when it may only look at it, `nil` when it may not open it.

`tab` is the segment after `/settings/instance/` (after `boundaries/`, e.g. `"roles"`), a string or an atom. A string that is not an existing atom is a tab nobody declared, and gets `default_access:`.

# `any_access?`

Whether `context` may open any instance settings tab (`tabs` limits it to those), for the links that lead to them.

# `default_access`

`access/2` for a tab nobody declared, e.g. an extension's own settings page.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
