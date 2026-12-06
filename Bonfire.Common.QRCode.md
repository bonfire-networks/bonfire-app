# `Bonfire.Common.QRCode`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/qr_code.ex#L1)

Renders text (usually a link) as a QR code, for a phone to scan: the two-factor setup secret, and anything else handed out in person.

# `svg`

The QR code for `text` as an SVG string, `width` pixels wide (264 unless set), or nil when `eqrcode` (an optional dependency) isn't available.

    iex> Bonfire.Common.QRCode.svg("https://example.local") =~ "<svg"
    true

---

*Consult [api-reference.md](api-reference.md) for complete listing*
