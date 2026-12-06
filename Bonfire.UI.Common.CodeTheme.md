# `Bonfire.UI.Common.CodeTheme`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/code_theme.ex#L1)

Generates `assets/css/current_code_theme.css`, the syntax highlighting colours for code blocks that `Bonfire.Common.Text` renders with the Lumis `:html_linked` formatter.

Each Bonfire (daisy) theme picks its Lumis theme in `config :bonfire, :ui, code_themes: %{"light" => "bamboo_light", ...}`. Each entry becomes a block scoped to `[data-theme="<name>"]`. Themes without an entry get an unscoped fallback whose colours are `light-dark(<"light" entry>, <"dark" entry>)`, which resolves against the color-scheme daisyUI sets per theme.

Called by `Bonfire.UI.Common.TailwindSources.generate/0`, so it runs with the dev watcher and `mix bonfire.gen_tailwind_sources`.

# `css`

# `generate`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
