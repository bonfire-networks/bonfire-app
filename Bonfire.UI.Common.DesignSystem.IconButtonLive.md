# `Bonfire.UI.Common.DesignSystem.IconButtonLive`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/design_system/icon_button/icon_button_live.ex#L1)

An icon-only button component with expanded touch targets.

- **Touch target expansion**: Visual size can be smaller while maintaining 44px tap area
- **aria-label required**: Icon buttons MUST have accessible labels
- **Focus-visible**: Clear keyboard focus indicators
- **Hover media queries**: Hover effects only on pointer devices

## Usage

    <.icon_button
      icon="ph:heart-fill"
      aria_label="Like this post"
      variant="ghost"
    />

    <.icon_button
      icon="ph:x"
      aria_label="Close"
      size="sm"
      phx_click="close"
    />

## Touch Target Strategy

The button pairs `touch-target-expanded` (positioning context) with an invisible
`.touch-target-hit-area` child span that extends the clickable area to 44px. This
allows the visual button to appear small while maintaining adequate touch targets
for mobile users (a real child rather than a pseudo-element, to avoid clashing with
DaisyUI tooltips, which own their `::before`/`::after`).

Visual sizes:
- `xs` - 24px visual, 44px touch area
- `sm` - 32px visual, 44px touch area
- `md` - 40px visual, 44px touch area (default)
- `lg` - 48px visual (already meets touch target)

# `icon_size_class`

Get the icon size class for current size (useful for slot content)

# `render`

## Attributes

* `icon` (`:string`) - Iconify icon identifier (required unless using default slot). Defaults to `nil`.
* `aria_label` (`:string`) (required) - Accessible label (REQUIRED for icon buttons).
* `variant` (`:string`) - Button style variant. Defaults to `"ghost"`. Must be one of `"primary"`, `"secondary"`, `"ghost"`, `"outline"`, `"danger"`, or `"soft"`.
* `size` (`:string`) - Visual size of the button. Defaults to `"md"`. Must be one of `"xs"`, `"sm"`, `"md"`, or `"lg"`.
* `loading` (`:boolean`) - Show loading spinner instead of icon. Defaults to `false`.
* `disabled` (`:boolean`) - Disable the button. Defaults to `false`.
* `type` (`:string`) - Button type attribute. Defaults to `"button"`. Must be one of `"button"`, `"submit"`, or `"reset"`.
* `pressed` (`:boolean`) - Toggle state for toggle buttons. Defaults to `nil`.
* `class` (`:any`) - Additional CSS classes. Defaults to `nil`.
* `icon_class` (`:any`) - Override the size-derived icon size class (e.g. w-4.5 h-[18px]). Defaults to `nil`.
* `id` (`:string`) - HTML id attribute. Defaults to `nil`.
* `phx_click` (`:any`) - Phoenix click event (string event name or JS command struct). Defaults to `nil`.
* `phx_target` (`:any`) - Phoenix click target. Defaults to `nil`.
* `phx_values` (`:map`) - Phoenix value attributes (map). Defaults to `%{}`.
* `tooltip` (`:string`) - Tooltip text (shown on hover). Defaults to `nil`.
* `tooltip_position` (`:string`) - Tooltip position. Defaults to `"top"`. Must be one of `"top"`, `"bottom"`, `"left"`, or `"right"`.
* `throttle` (`:integer`) - Throttle clicks in milliseconds. Defaults to `nil`.
* `debounce` (`:integer`) - Debounce clicks in milliseconds. Defaults to `nil`.
* `confirm` (`:string`) - Confirmation message. Defaults to `nil`.
* Global attributes are accepted. Additional HTML attributes.
## Slots

* `inner_block` - Custom icon content slot (overrides icon prop).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
