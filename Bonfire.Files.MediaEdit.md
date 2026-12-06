# `Bonfire.Files.MediaEdit`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/media_edit.ex#L1)

# `apng_size`

`{width, height}` of the image at `path` if it is an APNG (animated PNG), else `nil`. An APNG is a PNG with an `acTL` chunk before its first `IDAT` chunk: it is found from those bytes alone, since it has the type and extension of a PNG, and its size is read from the `IHDR` chunk, so neither needs a tool or the `Image` library.

No tool here writes an APNG, so resizing one keeps only its first frame: see `apng_transform/3`.

# `apng_transform`

What to do with the file at `path` when it may be an APNG: `nil` if it isn't one (the caller goes on to its usual transformation), `:noaction` if it is one that fits in `max_width` x `max_height` (stored as it is, so its frames and loop stay; the location check still applies), else a transformation that refuses it with a `%Bonfire.Fail{}`, since resizing it would flatten it to its first frame.

# `apply_transform`

Runs a transform on a file, as the `MediaEdit` functions return them (`image/4`, `thumbnail/3`, `heif_to_webp/4`...): `{cmd, args}`, `{cmd, args, ext}`, a 2-arity function (or `{function, _}`), `:noaction` (the file as it is), `:skip` and `nil` (no file). Gives `{:ok, file}` or `{:error, reason}`.

It runs the transform with `Entrepot.Transform.apply/4`, a tool being available as `choose_executable/2` says.

# `banner`

# `block_untrusted_loaders`

Sets `VIPS_BLOCK_UNTRUSTED=TRUE` in the OS environment (so every `vipsthumbnail` or `vips` subprocess, and libvips loaded through vix, refuses the untrusted loaders, eg. ImageMagick's) unless an admin already set it to something. Call it at boot, before `capabilities/0`.

# `blur`

# `capabilities`

What this machine can do with an upload, probed from the tools found (so call it once, at boot, not per upload):

- `:resize`: a tool that can shrink a JPEG, PNG or WebP (`vipsthumbnail`, ImageMagick's `convert`, or the `Image` library)
- `:heic` (also for HEIF) and `:avif`: a tool that decodes a sample of the format (libvips, or ImageMagick). The `Image` library alone doesn't count, as it can lack an HEVC decoder.
- `:svg`: `SvgSanitizer` is loaded, or this is a dev build (which stores SVG unsanitised)

Each probe can be forced on or off like any tool, with `Process.put([:bonfire_files, :choose_executable, name], true | false)` for `"vipsthumbnail"`, `"convert"`, `Image` and `SvgSanitizer`. The decoder probe of a tool is forced with the name `"<tool>_heif"` (`"vipsthumbnail_heif"`, `"convert_heif"`) for every format, or `"<tool>_heic"` or `"<tool>_avif"` for one. The environment is set with`Process.put([:bonfire_files, :env], :dev)`.

# `choose_executable`

Use a small indirection so tests can override tool availability by setting `Process.put([:bonfire_files, :choose_executable, name], value)` where `value` can be `false` (force missing), `true` (force present), or a binary/atom to manually override the path/module.
  Falls back to `System.find_executable/1` or `Extend.module_available?/1`.

# `declared_pixels`

The number of pixels an image declares in its header (width times height), or `nil` if that can't be read. Nothing is decoded: a few KB of PNG can declare billions of pixels, which is what a thumbnailer would then try to allocate.

Reads it with the `Image`/vix header when that is available, else with `vipsheader`.

# `dimensions`

Returns the pixel dimensions of an image (given as path, binary, or stream) as `{width, height}`, or `nil` if they can't be read.

Uses the `Image`/vix header so it does not fully decode the image, making it cheap enough to call at render time as a lazy backfill.

# `dominant_color`

Returns the dominant color of an image (given as path, binary, or stream) as HEX value.

`bins` is an integer number of color frequency bins the image is divided into. The default is 10.

# `frame_to_scrub`

# `heif_to_webp`

The transformation that converts a HEIC, HEIF or AVIF image to WebP, always (even when it is small enough), shrunk to fit the given size and with its metadata removed. The file is then stored as a `.webp`. The frames of an animated AVIF are kept by ImageMagick: libvips reads an animated AVIF only through its ImageMagick loader, which is blocked as untrusted (`VIPS_BLOCK_UNTRUSTED`, set at boot by `block_untrusted_loaders/0` unless an admin set it), so `vipsthumbnail` can't open one.

It tries `vipsthumbnail`, then ImageMagick, then the `Image` library, whichever is available and able to read the format (the libheif support of each is a separate package on some systems). When none can, the result is an error naming the file and its format, so the original is never stored as it was.

# `image`

The transformation that shrinks an uploaded image to fit the given size and removes its metadata, or `nil` if its type can't be handled. A GIF or WebP keeps all its frames.

# `image_ext`

The extension of the image type found in the file's bytes (as `scope.file_info.media_type`, which the uploaders get), or that of the file name where there is none or it isn't one of the types handled here.

# `image_quality`

JPEG/WebP quality (1-100) used when resizing uploaded images. Defaults to 90 to avoid the visible degradation of ImageMagick's implicit quality 75.

# `image_resize_thumbnail`

# `image_save_temp_file`

# `resize_tool`

The first tool that can shrink a JPEG, PNG or WebP (`@resize_executables` in order, then the `Image` library), or `nil`. The transforms (`image/4`, `thumbnail/3`, `banner/4`) try the same tools in the same order.

# `sanitize_svg`

The transformation that makes an SVG safe to serve: scripts, event handlers, `foreignObject`, external references and the like are removed (and with them the `<metadata>`), with `SvgSanitizer` (an optional dependency, only in builds that have its precompiled binaries).

Where that is not available the SVG is stored as it is in dev only, and refused elsewhere. An SVG that can't be sanitised is refused too.

# `sanitize_svg_binary`

Sanitises the bytes of an SVG, see `sanitize_svg/0`. Returns `{:ok, binary}` or `{:error, %Bonfire.Fail{}}`.

# `strip_author_metadata?`

Whether resized images have all their metadata removed, rather than keeping the author's copyright and artist tags.

# `strip_metadata`

The transformation that removes the metadata (GPS included) from a GIF or WebP without decoding and encoding it again, so its frames come out as they went in. `nil` for other types, or where `gifsicle` (GIF) or `webpmux` (WebP) is not available.

# `svg?`

Whether the file is an SVG: by the type found in its bytes (as in the `scope`, when given), else by the extension of its name.

# `svg_sanitizer`

The module that makes an SVG safe, or `nil` when it isn't compiled in.

# `thumbnail`

# `thumbnail_pdf`

# `thumbnail_video`

# `tool_available?`

Whether a tool (an executable's name, or a module) is available, as `choose_executable/2` says, so tests can force it on or off.

# `video_convert`

Converts video into a browser-supported format. NOTE: in dev mode on OSX, you can install ffmpeg with maximal features using https://gist.github.com/Piasy/b5dfd5c048eb69d1b91719988c0325d8?permalink_comment_id=3812563#gistcomment-3812563

# `video_image_thumbnail`

# `video_strip`

The transformation that removes the metadata (the location included) from an MP4 or WebM without encoding it again: video and audio are copied as they are, while the global and stream metadata, the chapters and any other track (eg. a GPS data track) are dropped. The type is the one found in the file's bytes (as `scope.file_info.media_type`). `nil` for other types, or where `ffmpeg` is not available.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
