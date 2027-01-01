# `Bonfire.Common.QRCode.WithIcon`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/qr_code/with_icon.ex#L1)

Draws a QR code in black and white with an icon in the middle, as part of the image, so that saved and printed copies have it too. Without an icon, it is an ordinary black and white code.

The icon goes in a round space. The squares it takes away are made up for by a higher level of error correction, which makes the code a little denser. Around the code is only the empty margin of 4 squares that the QR standard asks for.

Another style can draw its codes with `svg/3`, to only choose the colours (as `Bonfire.Common.QRCode.PixelFire` does).

# `clear_middle`

The code's `dark_squares/1` with a round space in the middle, for an icon.

# `dark_squares`

The code's squares as rows of booleans, true for a dark one, without any margin.

# `light`

The colour of the light squares.

# `pixels`

The whole picture, margin included, as rows of colours, given the code's `dark_squares/1` and the function for their colour (see `svg/3`).

# `svg`

As `svg/2`, with the colour of each dark square given by `colour`, a function of its column, its row and the width of the code in squares. Every colour must be dark enough to contrast with white.

The icon is in `opts[:icon_colour]`, or else black.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
