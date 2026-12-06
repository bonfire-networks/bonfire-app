# `Bonfire.Common.Docs`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/docs.ex#L1)

Reads the docs and guides shown in the app.

# `dir`

The folder of the docs' markdown pages: `docs/exdoc` as `just docs` builds it, unless configured.

# `example_parts`

Renders a markdown guide as HTML, cut where a live example goes: `{:html, html}` for each part between, and `{:example, examples_module, example_id}` for each link alone on its line whose URL is `example:<examples module>/<example id>`, such as `[Try it](example:Bonfire.UI.Boundaries.YesMaybeFalseLive.Examples/can)`. Where the docs cannot run LiveView (such as on the ExDoc site) the link stays a link.

An examples module has `examples/0` (see `Bonfire.UI.Boundaries.YesMaybeFalseLive.Examples`). A link naming a module that does not exist or has no `examples/0` is dropped.

# `page`

The markdown of the docs page called `name` (its file name without `.md`), or `{:error, :not_found}`. A name is letters, digits, dots, dashes and underscores, starting with a letter or digit, so it cannot reach outside `dir/0`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
