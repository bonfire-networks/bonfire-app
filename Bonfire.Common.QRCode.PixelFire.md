# `Bonfire.Common.QRCode.PixelFire`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/qr_code/pixel_fire.ex#L1)

Draws a QR code as pixel art in the colours of Bonfire's logo: the code's dark squares form a fire, with a golden middle, red at its base and around it, and black at its sides and above it, on white.

Scanners only need dark and light to stay apart, so every colour is dark enough to contrast with white (at least 3 to 1), and still does when printed in black and white. A brighter yellow would be taken for white.

Only the colours are chosen here: `Bonfire.Common.QRCode.WithIcon` draws the code, and the icon in the middle.

# `colour`

The colour of the dark square in column `x` and row `y` of a code `size` squares wide.

# `colours`

The colours of the dark squares.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
