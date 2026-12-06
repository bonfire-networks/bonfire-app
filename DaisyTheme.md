# `DaisyTheme`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/daisy_theme.ex#L1)

Validates and emits the tokens supported by Bonfire custom themes.

# `keys`

Returns the custom-theme tokens that Bonfire supports.

# `normalize_value`

Normalizes a Bonfire custom-theme token before storing or emitting it as CSS.

Colour picker widgets expose bare hex values, while CSS requires the `#` prefix. Other known tokens are kept as simple CSS token values, but declarations with characters that could break out of a CSS custom property are rejected.

# `style_attr_overrides`

Emits CSS variables only for recognised keys present in `config`.

Use this for the user/instance *custom* palette: emitting only the variables the
user actually set lets every other variable fall through to the active base theme
(`data-theme`), instead of forcing DaisyTheme's defaults onto the whole document.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
