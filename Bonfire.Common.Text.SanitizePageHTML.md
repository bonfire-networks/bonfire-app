# `Bonfire.Common.Text.SanitizePageHTML`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/text_sanitize_page_html.ex#L2)

Sanitises the HTML of a page or a section written on this instance: everything `Bonfire.Common.Text.SanitizeImportedHTML` does (its tags, attributes and URLs, and removing anything that could run), except that a `class` keeps every token that looks like a utility class, as the layout of a page is written with them.

Limitation: any such class is kept, so page content can use the instance's own styles; use it for content only people allowed to write pages can store.

# `before_scrub`

# `sanitize`

# `scrub`

# `scrub_attribute`

# `scrub_attributes`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
