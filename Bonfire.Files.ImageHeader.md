# `Bonfire.Files.ImageHeader`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/image_header.ex#L2)

Reads the pixel size an image file declares, from its header bytes, with no tool and no decoding: a PNG (`IHDR`), a JPEG (the first start-of-frame marker, baseline or progressive), a WebP (`VP8 `, `VP8L` or `VP8X`) and a GIF (the logical screen).

This is the reader of last resort (it is the last fallback of `Bonfire.Files.MediaEdit.dimensions/1`): it trusts what the file declares, and never checks that the pixel data fits it. That is enough to cap the pixels of an upload, or to compare a size with a box, but a decoder can still refuse a file whose header lies. Prefer `Bonfire.Files.MediaEdit.dimensions/1` where a tool or the `Image` library may be there: it uses this module only when they can't read the file.

# `complete?`

Whether the file at `path` ends where its format says it does: a PNG with its `IEND` chunk last, a JPEG with its end marker (`FFD9`, allowing zero bytes of padding after it), a WebP whose RIFF size is the size of the file minus its 8 header bytes.

This catches a file cut short (an interrupted upload, a truncated download), which has a sound header and so still gives a size. It cannot find damage in the middle of the data: for that, decode the file (`Bonfire.Files.MediaEdit` with a tool installed). A file of another type (GIF, AVIF, HEIC, TIFF, SVG, or text that is no image) is not judged and gives `true`; a file that can't be read gives `false`. Takes a path only. A JPEG or WebP with other data appended after its end is not complete by this check.

# `size`

The `{width, height}` the file at `path` declares, or `nil` when it isn't a PNG, JPEG, WebP or GIF, its header is cut short, or it can't be read.

Reads a few bytes at a time from the start of the file (a JPEG with large `APPn` segments is walked segment by segment, without reading them). Takes a path only: not a binary of image bytes, a stream, or a file of another type (TIFF, HEIC, AVIF and SVG are not read: for those, use `Bonfire.Files.MediaEdit.dimensions/1` with a tool installed). A size of 0 in either side is `nil`.

# `size_of_bytes`

The `{width, height}` that the bytes of an image declare (eg. a fetched icon held in memory), read as `size/1` reads a file, with the same types and limits. `nil` when they aren't a PNG, JPEG, WebP or GIF, or the header is cut short.

The bytes are read in memory, with no temp file. For an image on disk, use `size/1`, which reads only the first bytes of the file rather than the whole file.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
