# `Bonfire.Common.QRCode.Style`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/qr_code/style.ex#L1)

How a QR code looks. A module with this behaviour can be the default style, or be asked for by name (see `Bonfire.Common.QRCode`).

# `svg`

```elixir
@callback svg(text :: String.t(), opts :: [width: pos_integer(), icon: String.t() | nil]) ::
  String.t()
```

The QR code for `text` as an SVG string. It is only called when `eqrcode` is available.

Options:
- `width`: in pixels, always set
- `icon`: the SVG of an icon to show in the middle, or nil. A style may leave it out.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
