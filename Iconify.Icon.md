# `Iconify.Icon`
[🔗](https://github.com/bonfire-networks/iconify_ex/blob/main/lib/icon.ex#L2)

A `Surface` component for rendering icons using various methods.

## Specifying what icon to use

- `iconify` or `icon`: Any icon from Iconify (https://icones.js.org)
- `solid`: Shorthand for Heroicons solid icons
- `outline`: Shorthand for Heroicons outline icons

## Extra Properties
- `svg`: Optionally pass SVG markup directly
- `mode`: Sets what rendering mode to use (see `Iconify` docs)
- `class`: Any CSS classes to apply to the icon

## Examples

    iex> alias Iconify.Icon
    iex> ~F"<#Icon iconify="heroicons:user-solid" class="w-6 h-6" />"
    # Returns rendered icon HTML

    iex> ~F"<#Icon solid="user" class="w-6 h-6" />"
    # Shorthand for heroicons v2 24px solid

    iex> ~F"<#Icon outline="user" class="w-6 h-6" />"
    # Shorthand for heroicons v2 24px outline

    iex> ~F"<#Icon mini="user" class="w-5 h-5" />"
    # Shorthand for heroicons v2 20px solid

    iex> ~F"<#Icon micro="user" class="w-4 h-4" />"
    # Shorthand for heroicons v2 16px solid

    iex> ~F"<#Icon svg="<svg>...</svg>" class="w-6 h-6" />"

## Properties

* **iconify** *:string, required: false, static: true*
* **icon** *:string, required: false, static: true*
* **solid** *:string, required: false, static: true*
* **outline** *:string, required: false, static: true*
* **mini** *:string, required: false, static: true*
* **micro** *:string, required: false, static: true*
* **svg** *:string, default: nil, required: false, static: true*
* **mode** *:atom, required: false, static: true*
* **class** *:css_class, default: nil*

# `class_to_string`

# `expand`

# `icon_name`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
