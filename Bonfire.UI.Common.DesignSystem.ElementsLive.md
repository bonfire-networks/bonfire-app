# `Bonfire.UI.Common.DesignSystem.ElementsLive`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/design_system/elements/elements_live.ex#L1)

Small presentational design-system primitives (HEEx function components),
bound to the theme tokens so they re-skin per `data-theme`.

Exposed via `Bonfire.UI.Common.DesignSystem` as `<.card>`, `<.badge>`, `<.avatar>`.
These reproduce the markup validated in the `/styleguide` (Jacobin design system).

# `avatar`

Avatar: circle, 0.7px inset red ring, neutral placeholder. Size via `class`
(default 35px). Falls back to a person icon when `src` is nil.

## Attributes

* `src` (`:string`) - Defaults to `nil`.
* `alt` (`:string`) - Defaults to `nil`.
* `class` (`:any`) - size + shape (default 35px). Defaults to `"size-8.75"`.
* `icon_class` (`:string`) - Defaults to `"size-6"`.
* Global attributes are accepted.

# `badge`

Outline pill badge (UMFRAGE / OFFEN): text-base uppercase, 0.7px border, rounded-selector.
## Attributes

* `variant` (`:string`) - Defaults to `"primary"`. Must be one of `"primary"`, or `"success"`.
* `dot` (`:boolean`) - Show a leading status dot (e.g. OFFEN). Defaults to `false`.
* `class` (`:any`) - Defaults to `nil`.
## Slots

* `inner_block` (required)

# `card`

Card surface: white (base-100), 0.7px secondary stroke, rounded-box.
## Attributes

* `padded` (`:boolean`) - Apply the standard card padding (p-card = 18px). Defaults to `true`.
* `tag` (`:string`) - Defaults to `"article"`.
* `class` (`:any`) - Defaults to `nil`.
* Global attributes are accepted. extra attrs (e.g. data-component, id).
## Slots

* `inner_block` (required)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
