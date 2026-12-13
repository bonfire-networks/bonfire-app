# `Bonfire.Files.MaxVersion`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/entrepot_integration/max_version.ex#L1)

The `max` version of an uploaded image: the largest stored file of the row, from which the versions of any definition added later are made.

It is the upload stripped of its metadata (and sanitised, for an SVG), cropped to `max_image_aspect_ratio` if it is more extreme, then shrunk only as far as the largest need of the image definitions requires, and never enlarged.

The boxes of the definitions are instance settings, so they are read on every call through the definitions' own functions, and nothing here holds a size.

# `add`

Adds the `max` version to the `versions` made for the upload of `file`, when it has one. A `max` that could not be made is left out (the upload is not refused for it), and one identical to the default file is not stored twice: it points at it.

  Limit: the sizes are read with `MediaEdit.dimensions/1` (the `Image` library, `vipsheader` or `identify`). When none of them can read the upload, nothing could crop or resize it either, so `max` is the default file at its original size (as for a GIF or an SVG): the ratio limit and the shrink to the largest box do not apply. Install one of those tools to get a `max` of its own.

# `applies?`

Whether an upload of this definition and type has a `max`: an image, of a definition that is one of the sizes above. A GIF is not resized, so its `max` is the file itself.

# `boxes`

The box of each image definition now, as `{kind, width, height}`.

# `fit_short_name?`

Whether the definition with this short name (`Bonfire.Files.Definition.short_name/1`, eg. `"image"`) is a fit one: its versions are the whole picture resized, not a cut of it. Only the definitions listed in this module are known: any other name (including `nil` or a name that is not a text) is not a fit one, so a definition added elsewhere must be listed here to count, and a crop definition (icon, banner) is never one.

# `limit_ratio`

The size of an upload once cropped to the ratio limit: the long side is cut to the limit times the short side.

# `max_aspect_ratio`

The most extreme ratio of the long side to the short side that an upload keeps (`[:bonfire_files, :max_image_aspect_ratio]`).

# `reuse_pixel_factor`

How many times the pixels of a fit definition's default file `max` may have for the default to be `max` (`[:bonfire_files, :max_reuse_pixel_factor]`, 2). An instance setting that applies to uploads made after it is saved: files already stored keep the versions they have. At 1 only an identical size is reused, and a high value stores one larger file where two smaller ones were made, so a small slot downloads more bytes than it needs; for that, keep the factor low (or at 1) and let each definition make its own file. Not checked against the other boxes: any number of 1 or more is accepted.

# `reuse_ratio?`

Whether `max` has fewer than `factor` times the pixels of the default file.

# `size`

The size of `max` for an upload of `{width, height}`: the largest need of the `boxes`, never more than the upload itself.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
