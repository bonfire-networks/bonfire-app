# `Bonfire.UI.Common.DesignSystem.Helpers`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/design_system/helpers.ex#L1)

Shared helper functions for design system components.
These handle common patterns like Phoenix LiveView attribute conversion.

# `phx_value_attrs`

Convert a map of phx_values to phx-value-* attributes.
Uses string keys to avoid atom table exhaustion from dynamic input.

## Examples

    iex> Bonfire.UI.Common.DesignSystem.Helpers.phx_value_attrs(%{id: 123, name: "test"})
    [{"phx-value-id", 123}, {"phx-value-name", "test"}]

    iex> Bonfire.UI.Common.DesignSystem.Helpers.phx_value_attrs(nil)
    []

# `rate_limit_attrs`

Build rate limiting attributes (throttle or debounce) as a list.
Returns an empty list if neither is set.

## Examples

    iex> Bonfire.UI.Common.DesignSystem.Helpers.rate_limit_attrs(500, nil)
    [{"phx-throttle", 500}]

    iex> Bonfire.UI.Common.DesignSystem.Helpers.rate_limit_attrs(nil, 300)
    [{"phx-debounce", 300}]

    iex> Bonfire.UI.Common.DesignSystem.Helpers.rate_limit_attrs(nil, nil)
    []

---

*Consult [api-reference.md](api-reference.md) for complete listing*
