# `Bonfire.UI.Common.DesignSystem.ButtonLive`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/design_system/button/button_live.ex#L1)

A design system Button component for actions (not navigation).

For navigation (links styled as buttons), use `LinkLive` with `variant` prop:

    <LinkLive to="/settings" variant="primary">Go to Settings</LinkLive>

- **Focus-visible**: Keyboard focus indicators only shown for keyboard navigation
- **Hover media queries**: Hover effects only on devices with precise pointers
- **Transitions**: Specific properties (never `transition-all`), 150ms duration
- **Reduced motion**: Respects `prefers-reduced-motion` via CSS utilities

## Phoenix LiveView Best Practices

- **Automatic loading states**: Uses `phx-click-loading:*` CSS variants for zero-JS loading feedback
- **Throttling/Debouncing**: Built-in support via `throttle` and `debounce` props
- **Confirmation dialogs**: Native browser confirm via `confirm` prop
- **Form integration**: Proper `phx-submit-loading` states for submit buttons

## Usage Examples

### Basic Click Handler

    <.button variant="primary" phx_click="save">
      Save Changes
    </.button>

### With Automatic Loading State (Recommended)

    <.button variant="primary" phx_click="save" loading_text="Saving...">
      Save Changes
    </.button>

### With Throttling (Prevent Rapid Clicks)

    <.button phx_click="like" throttle={500}>
      Like
    </.button>

### With Confirmation

    <.button variant="danger" phx_click="delete" confirm="Are you sure?">
      Delete
    </.button>

### Form Submit Button

    <.button type="submit" loading_text="Submitting...">
      Submit Form
    </.button>

## Variants

- `primary` - Main call-to-action (default)
- `secondary` - Secondary actions
- `ghost` - Minimal, transparent background
- `outline` - Border only, transparent background
- `danger` - Destructive actions (red)
- `soft` - Subtle background tint

## Sizes

- `xs` - Extra small (32px height, smaller touch target - use sparingly)
- `sm` - Small (36px height)
- `md` - Medium (41px height, default)
- `lg` - Large (52px height)

# `render`

## Attributes

* `variant` (`:string`) - Button style variant. Defaults to `"primary"`. Must be one of `"primary"`, `"secondary"`, `"ghost"`, `"outline"`, `"muted"`, `"danger"`, or `"soft"`.
* `size` (`:string`) - Button size - md is the default. Defaults to `"md"`. Must be one of `"xs"`, `"sm"`, `"md"`, or `"lg"`.
* `full_width` (`:boolean`) - Full width button. Defaults to `false`.
* `circle` (`:boolean`) - Make button circular (for icon-only buttons). Defaults to `false`.
* `icon_left` (`:string`) - Icon to show before text (iconify format). Defaults to `nil`.
* `icon_right` (`:string`) - Icon to show after text (iconify format). Defaults to `nil`.
* `class` (`:any`) - Additional CSS classes. Defaults to `nil`.
* `loading` (`:boolean`) - Manually control loading state (prefer automatic via phx-click-loading). Defaults to `false`.
* `disabled` (`:boolean`) - Disable the button. Defaults to `false`.
* `loading_text` (`:string`) - Text to show during loading (enables automatic loading indicator). Defaults to `nil`.
* `id` (`:string`) - HTML id attribute. Defaults to `nil`.
* `type` (`:string`) - Button type attribute. Defaults to `"button"`. Must be one of `"button"`, `"submit"`, or `"reset"`.
* `aria_label` (`:string`) - Accessible label (required for icon-only buttons). Defaults to `nil`.
* `form` (`:string`) - Form name for submit buttons. Defaults to `nil`.
* `phx_click` (`:string`) - Phoenix click event name. Defaults to `nil`.
* `phx_target` (`:any`) - Phoenix click target (component or selector). Defaults to `nil`.
* `phx_values` (`:map`) - Phoenix value attributes as map (becomes phx-value-*). Defaults to `%{}`.
* `throttle` (`:integer`) - Throttle clicks in milliseconds (prevents rapid clicking). Defaults to `nil`.
* `debounce` (`:integer`) - Debounce clicks in milliseconds (waits for pause). Defaults to `nil`.
* `confirm` (`:string`) - Confirmation message (shows browser confirm dialog). Defaults to `nil`.
* Global attributes are accepted. Additional HTML attributes.
## Slots

* `inner_block` (required) - Button content.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
