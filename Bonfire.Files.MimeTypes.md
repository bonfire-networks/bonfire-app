# `Bonfire.Files.MimeTypes`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/mime_types.ex#L1)

# `allowed_media`

# `canonical_extension`

The extension a file of this media type is stored under (the first one listed for it), or `nil` where the type has none listed.

# `extension_of_type?`

Whether `extension` (with or without its dot, any case) is one of those listed for the media type.

# `extra_known_types`

# `extra_media`

# `heif_media`

Image types that are accepted by the image and emoji uploaders only because they are converted to WebP on upload (see `Bonfire.Files.MediaEdit.heif_to_webp/4`), so none is ever stored as it was uploaded.

# `image_media`

# `normalize_type`

Normalizes detected WAV aliases so the stored type matches the upload allowlist.

Other types are left unchanged; the detector remains responsible for identifying file contents. The aliases of the JPEG, PNG and WAV types that servers send in a Content-Type header are mapped too.

    iex> Bonfire.Files.MimeTypes.normalize_type("audio/x-wav")
    "audio/wav"

    iex> Bonfire.Files.MimeTypes.normalize_type("audio/wave")
    "audio/wav"

    iex> Bonfire.Files.MimeTypes.normalize_type("audio/vnd.wave")
    "audio/wav"

    iex> Bonfire.Files.MimeTypes.normalize_type("image/jpg")
    "image/jpeg"

    iex> Bonfire.Files.MimeTypes.normalize_type("image/pjpeg")
    "image/jpeg"

    iex> Bonfire.Files.MimeTypes.normalize_type("image/x-png")
    "image/png"

    iex> Bonfire.Files.MimeTypes.normalize_type("audio/wav")
    "audio/wav"

    iex> Bonfire.Files.MimeTypes.normalize_type("application/octet-stream")
    "application/octet-stream"

# `put_heif_type`

Sets the `media_type` of the metadata of a file to the HEIC, HEIF or AVIF type its `ftyp` brand gives, where the detector found another one (or none). Other files are left as they are.

# `required_capability`

The capability (see `Bonfire.Files.MediaEdit.capabilities/0`) an image type needs to be accepted: `:heic` for HEIC and HEIF, `:avif` for AVIF, `:resize` for JPEG, PNG and WebP, `:svg` for SVG, `nil` for all else.

# `split_by_capabilities`

Splits a map of media types and their extensions into `{accepted, dropped}` by the capabilities given: `dropped` is a map of each type left out to the capability it lacks.

# `supported_media`

# `unique_extension_for_mime`

# `video_media`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
