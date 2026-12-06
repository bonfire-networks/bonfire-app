# `Bonfire.Common.Text.SanitizeImportedHTML`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/text_sanitize_imported_html.ex#L2)

Sanitises the HTML of an article imported from another site (eg. Ghost, WordPress), keeping more of its structure than `Bonfire.Common.Text.SanitizeHTML`: figures and their captions, sections, galleries, `picture`, `details`, audio and video players, superscripts and subscripts, a text's writing direction (`dir`), a link's `rel` tokens, and the source's own card and block classes (`kg-*`, `wp-block-*`, alignment, image size, `language-*`). Everything `SanitizeHTML` allows is allowed too. Anything that could run is removed with its content: scripts, styles, forms and their controls, SVG, iframes, objects and embeds; as are event, `style` and `data-*` attributes, and URLs that aren't web addresses.

The allow-lists are the module attributes below: add a tag, an attribute or a class pattern there.

# `before_scrub`

# `sanitize`

# `scrub`

# `scrub_attribute`

# `scrub_attributes`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
