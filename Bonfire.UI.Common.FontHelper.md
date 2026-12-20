# `Bonfire.UI.Common.FontHelper`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/themes/font_helper.ex#L1)

# `font_for`

Look up the configured font for the given context (typically a Plug.Conn or assigns)
and return `{font_name, href}` — the human-readable name (used for the `--font-sans`
CSS variable) and the static path to the font's CSS file (with digest, when applicable).

# `preload_hrefs`

Static paths (digested when applicable) of the critical font files for the
configured font, for `<link rel="preload" as="font">` hints. The paths match
the `url()`s inside the font's CSS file, so the preloaded response is reused
when the stylesheet requests the same font.

# `preload_hrefs_for_label`

# `push_current_font`

Pushes the font that applies to the current user (see `font_for/1`), eg. after their own choice was deleted.

# `push_font`

Pushes a `set_font` event so the `phx:set_font` listener in `root.html.heex` swaps the
font CSS link's href and updates the `--font-sans` CSS variable. Keeps the head in sync
without requiring a full page refresh.

# `resolve`

Splits a raw font label like `"Inter (Latin Languages)"` into `{font_name, href}`.

Examples:
  `"Inter (Latin Languages)"` → `{"Inter", "/fonts/inter-latin.css"}`
  `"Luciole"`                 → `{"Luciole", "/fonts/luciole.css"}`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
