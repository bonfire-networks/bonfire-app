# `Bonfire.UI.Common.TailwindSources`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/tailwind_sources.ex#L1)

Generates `assets/css/_tailwind_sources.css` so Tailwind v4 sees all bonfire extensions.

Tailwind v4 respects `.gitignore` when expanding wildcards in `@source`, so gitignored extensions and forks match nothing with a wildcard. Explicit per-extension `@source` lines do work, so this module generates one pair per bonfire dep whose `lib/` contains Phoenix/Surface templates or LiveView/View modules.

Registered as a Phoenix watcher in `config/dev.exs` so the file is regenerated whenever the server starts. Can also be run manually via `mix bonfire.gen_tailwind_sources` if necessary (e.g. before a prod build or in CI scripts).

Also generates the code highlighting theme, see `Bonfire.UI.Common.CodeTheme`.

# `css_path`

Path of a generated file in bonfire_ui_common's `assets/css/`, whether it's a local extension or a dep.

# `generate`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
