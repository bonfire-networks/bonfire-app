# `Bonfire.Files.ServingSize`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/serving_size.ex#L2)

The largest image file the instance serves as it is (the serving size), the upload limit that follows from it (the serving size times a ratio), and the metadata check an image passes to be kept as it was uploaded.

Three instance settings, all in the upload limits of the media page:
- `[:bonfire_files, :max_image_serving_size]` (MB, default 0.5)
- `[:bonfire_files, :image_upload_ratio]` (default 20, so the default upload limit is 10 MB)
- `[:bonfire_files, :keep_image_metadata_except_location]` (off by default; see `metadata_check/0`)

The fourth setting of a kept original, `[:bonfire_files, :strip_author_metadata]`, is read by `Bonfire.Files.MediaEdit.strip_author_metadata?/0`.

The image definitions that take part are `Bonfire.Files.ImageUploader`, `BannerUploader`, `IconUploader` and `InstanceIconUploader`: their `max_file_size/0` is `max_upload_size/0`. `EmojiUploader` and `Bonfire.Files.FaviconStore` have their own limits and don't take part. Images only: videos and documents keep their own limits.

# `keep`

Whether an image upload is stored as it is, or stripped of its metadata without re-encoding it, which a definition's `:default` transform asks before it re-encodes: `:noaction` (store the upload untouched), a transformation (store the stripped copy it makes, see `strip/3`) or `nil` (go on to the usual transformation).

`box` is the `{kind, width, height}` of the definition, `:fit` (the whole picture resized into the box) or `:crop` (the box filled and cut), as in `Bonfire.Files.MaxVersion.boxes/0`. `scope` is the upload's scope: its type is the one found in the bytes, and an upload option `metadata_check: :location` in it (see `metadata_check/0`) asks for that check whatever the setting.

All of these must hold, else `nil`:
- the image is a JPEG, PNG, WebP or GIF (an SVG, HEIC and the like have their own transformation; an animated PNG is dealt with before this, by `Bonfire.Files.MediaEdit.apng_transform/4`)
- the file is at or under the serving size (`serving_size/0`)
- its size can be read (`Bonfire.Files.MediaEdit.dimensions/1`, which reads the header bytes when no tool is installed), and it is close to the box. For a `:fit` box that is: fewer than `Bonfire.Files.MaxVersion.reuse_pixel_factor/0` times the pixels of its size fitted into the box (`MaxVersion.reuse_ratio?/3`), the same leeway as the reuse of the largest stored file, so an original a little bigger than the box is kept. For a `:crop` box it is: no side outside the box, as the definition would cut it
- it passes the metadata check (`metadata_check/0`), after being stripped where the check is `:any` (`strip/3`)
- it is not cut short: it ends where its format says (`Bonfire.Files.ImageHeader.complete?/1`: a PNG's `IEND`, a JPEG's end marker, a WebP's RIFF size)

Limits: this does not decode the image, so a file whose header and end are sound but whose data in the middle is damaged is kept as long as it passes (a resize would have refused it). With no resize tool, this is also what lets an upload through: an upload that is not kept is refused as before (`:no_image_tool`).

# `max_upload_size`

The upload limit of an image in bytes, which is the `max_file_size/0` of the image definitions.

In this order: the serving size setting when it is set, times the ratio; else the environment variable `UPLOAD_LIMIT_IMAGES` (MB, a whole number above 0), as it is; else the default serving size times the ratio, which is 10 MB when nothing is set (it was 5 MB before the serving size existed). A value stored under the old setting `[:bonfire_files, :max_user_images_file_size]` is not read. An image over the limit is refused at upload, not resized.

# `metadata_check`

The metadata an image may carry to be kept as it was uploaded, from the toggle `[:bonfire_files, :keep_image_metadata_except_location]`: `:any` (the toggle off, the default) keeps only an image with no EXIF, XMP or IPTC block (see `Bonfire.Files.EmbeddedMetadata`); `:location` (the toggle on) keeps an image that has no location in it (see `Bonfire.Files.LocationMetadata`), whatever else it carries. An image that does not pass is re-encoded, which removes its metadata.

A caller can ask for `:location` for one upload, whatever the setting, with the upload option `metadata_check: :location` (for example the instance icon and banner); `:any` can't be asked for that way, as it is the stricter one.

# `serving_size`

The serving size in bytes: the largest image file that is stored as it was uploaded (when it also passes the metadata check and is close to the size it would be resized to).

In this order: the serving size setting when it is set; else, when the environment variable `UPLOAD_LIMIT_IMAGES` (MB) is set to a whole number above 0, that limit divided by the ratio; else the default of 0.5 MB. The old setting `[:bonfire_files, :max_user_images_file_size]` is not read. A limit for another kind of file (videos, documents) is not changed by this.

# `strip`

What to do with an image that is to be kept, as far as its metadata goes: `:noaction` (store it as it is), a transformation (store what it makes), or `nil` (don't keep it: re-encode it).

The image type is the one found in the bytes (`scope.file_info.media_type`), else the one of `filename`: JPEG, PNG (animated or not), WebP or GIF. With the check `:location` (the setting, or the upload option in `scope`, see `metadata_check/0`) nothing is stripped: the file is kept as it is when it has no location, else `nil`. With the check `:any`: a file with no EXIF, XMP or IPTC block is kept as it is; one with a block is stripped without re-encoding it (`Bonfire.Files.MediaEdit.strip_to_file/3`: `exiftool`, else `jpegtran` for a JPEG, `webpmux` for a WebP, `gifsicle` for a GIF, the colour profile kept where the tool can), and the stripped copy is kept when `Bonfire.Files.EmbeddedMetadata.find/1` finds nothing left in it.

Limits: `nil` (so a re-encode, which removes the metadata) when no tool can strip the type (a PNG with no `exiftool`), when it fails, when something is left, or when the file's EXIF orientation is not 1 or can't be read (removing the EXIF of a turned picture would show it turned, and a re-encode turns the pixels). A GIF has no orientation. The setting `strip_author_metadata` is read by the exiftool strip and by `EmbeddedMetadata.find/1`, not here: when it is off, a kept original keeps its EXIF Artist and Copyright tags and ICC profile; when it is on, all metadata is removed. The other strip tools (jpegtran, gifsicle, webpmux) remove those tags in either case. The stripped copy is a temporary file marked as one, like the output of a re-encode; one whose transformation is never run (the upload is refused first) stays in the temporary directory.

# `upload_ratio`

How many times the serving size an image upload may be (`[:bonfire_files, :image_upload_ratio]`, default 20). Applies to uploads made after it is saved. A high ratio lets members upload large images that are then re-encoded (which costs the server time and memory); at 1 an upload can't be bigger than what would be kept as it is.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
