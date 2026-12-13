# `Bonfire.Files.EmbeddedMetadata`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/embedded_metadata.ex#L2)

Finds out whether an image file carries any EXIF, XMP or IPTC block. One reader is used: `exiftool` where `Bonfire.Files.MediaEdit.choose_executable/2` finds it (for its EXIF, XMP and IPTC groups only), else the byte scan below, which needs no tool and decompresses nothing, since a block that is there is enough. They are not both run: on every real JPEG, PNG, WebP and GIF fixture the scan finds nothing that `exiftool` misses (the tests record where they differ). Either can be forced off in a test: `Process.put([:bonfire_files, :choose_executable, "exiftool"], false)`, and the same with `"scan"`.

What the byte scan looks for, by format (the format is the one found in the file's first bytes, not its name):
- JPEG: an `APP1` segment that starts with `Exif` (EXIF) or an XMP namespace (XMP), and an `APP13` segment that starts with `Photoshop` (IPTC). The segments are walked up to the start of the scan.
- PNG: an `eXIf` chunk (EXIF), an `iTXt` chunk with the keyword `XML:com.adobe.xmp` (XMP), and a `tEXt`, `zTXt` or `iTXt` chunk with a keyword `Raw profile type exif`, `xmp` or `iptc` (ImageMagick's way of keeping them). All chunks are walked, as a block may follow the image data.
- WebP: an `EXIF` chunk (EXIF) or an `XMP ` chunk (XMP). WebP has no IPTC block.
- GIF: an XMP application extension (XMP). GIF has no EXIF or IPTC block.

Not covered: other types (TIFF, HEIC, AVIF, SVG and the like keep their metadata in structures this does not walk), and metadata held in a comment, an ICC colour profile or a thumbnail. A file of another type, one that is cut short, or one that can't be read is never called clean (see `find/1`).

# `find`

The kind of block the image at `path` carries (`"EXIF"`, `"XMP"` or `"IPTC"`: the first found), or `nil` if it has none.

Limits: with no `exiftool` installed the scan reads JPEG, PNG, WebP and GIF only (`exiftool` reads more types, and finds nothing the scan finds, except the made-up blocks of some synthetic test PNGs). With `exiftool`, a failure of the tool gives the description too. For any other type the scan can't read, a file cut short in the middle of a segment or chunk, a missing file or a path that can't be read, it returns a description of why it could not tell (a text that is not one of the three kinds), never `nil`, so a caller that keeps a file only when this returns `nil` keeps nothing it did not read. For a location only, use `Bonfire.Files.LocationMetadata.find/1`, which also reads other types with the tools of the system.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
