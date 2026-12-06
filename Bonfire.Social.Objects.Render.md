# `Bonfire.Social.Objects.Render`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/objects/render.ex#L1)

Renders an object (and optionally its reply tree) as markdown or HTML, for download/export and for serialising a thread into other formats (e.g. the Zenodo metadata in `bonfire_open_science`).

Type-agnostic on purpose: everything here reads the shared `Bonfire.Data.Social.PostContent` mixin (`name`, `summary`, `html_body`) and the generic `created`/`activity` assocs, so it serialises any object carrying a post content — `Bonfire.Data.Social.Post`, `Bonfire.Articles.Article`, etc. — identically.

Lives in `bonfire_social` (rather than a UI extension) because it is plain string serialisation with no Phoenix/LiveView involvement, so federation, the API, RSS and export paths can all reach it.

# `get_primary_image`

# `object_to_markdown`

Like `to_markdown/2` but for an object and its activity already separated out.

# `render_markdown_content`

Renders one object's content as markdown: the author line, `## title`, `### summary` and body, each line quoted `level` deep.

# `render_replies`

Renders a thread's replies (or an already-loaded list of replies) as `:markdown` (each level quoted one `>` deeper) or `:html` (each level in a nested `blockquote`).

# `to_markdown`

Serialises an object as markdown, optionally with YAML frontmatter and its reply tree.

Options:
- `with_frontmatter`: prepend a YAML frontmatter block (title, description, uri, date, author, image). Note that `URIs.canonical_url/1` requires the object's `:peered` to be preloaded at the source.
- `with_replies`: append the (public) reply tree, each level quoted one `>` deeper.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
