# `Bonfire.Files.LocationMetadata`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/location_metadata.ex#L2)

Finds out whether a file still carries the location of where it was made: GPS in EXIF, XMP, QuickTime/MP4 atoms and the like.

`find/1` prefers real tools, and runs a chain per format: `exiftool` (when present), then the tools of that format that are installed, then the byte scan as a last extra check. A positive from any step counts, as each step sees different structures (eg. `ffprobe` misses an MP4 `loci` box, which the scan finds). Each tool can be forced on or off with `Bonfire.Files.MediaEdit.choose_executable/2`. All steps look for the same things: coordinates (`GPSLatitude`, `GPSLongitude`, ISO 6709), not the word "location" or a place name.

The tools per format (the format is the one found in the file's bytes, not its name):
- JPEG, PNG, TIFF: `vipsheader -a` (EXIF GPS tags) and `vipsheader -f xmp-data` (XMP, also the compressed XMP of a PNG), ImageMagick `identify` (EXIF GPS tags) and `magick` (XMP, but not a compressed PNG one)
- WebP: `vipsheader` and `webpmux -get xmp` (ImageMagick reads no WebP metadata when only pinging, and decoding the pixels costs too much)
- HEIC: `vipsheader -a`, `identify`
- GIF: `gifsicle --extension-info` (the XMP extension)
- PDF: `pdfinfo -meta` (the XMP of the catalog, also when compressed)
- MP4, MOV, WebM: `ffprobe` (ISO 6709 tags such as `location`)
- SVG and anything else: the scan only

The scan looks for:
- an EXIF GPS block: a TIFF header (in a JPEG, PNG `eXIf`, WebP `EXIF` chunk, HEIC or a TIFF file) whose first directory points to a GPS directory (tag `0x8825`) that holds a latitude or longitude. Offsets and tag order are checked, so bytes that only look like a header are not taken for one;
- the XMP/attribute keys `GPSLatitude` and `GPSLongitude` (`exif:`, `drone-dji:` and such), in any text: an XMP packet in an image, a PDF or an SVG;
- in an MP4/QuickTime file, only the metadata boxes (`moov`, `meta`, `udta`, XMP `uuid`) are read, not the media data: the `©xyz` and `loci` location boxes, the `com.apple.quicktime.location.ISO6709` key, an ISO 6709 string (`+48.8584+002.2945`), and a GoPro `gpmd` or Google `camm` data track. In a WebM, the whole file is searched for the keys and an ISO 6709 string.

Not covered by the scan: metadata inside a compressed stream (eg. a compressed XMP packet in a PDF or PNG), which only `exiftool`, `vipsheader` (PNG) and `pdfinfo` (PDF) read.

# `find`

What location the file at `path` still carries (a short description), or `nil` if none was found. Runs `exiftool`, the tools of the file's format and the byte scan, in that order, and stops at the first that finds a location.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
