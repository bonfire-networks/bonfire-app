# `Bonfire.Files.InstanceIconUploader`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/definitions/instance_icon_uploader.ex#L2)

Uploader for the instance icon used in navigation, favicons, and social previews.

Raster uploads are kept large enough for high-density displays without making every avatar use the same larger payload. Vector uploads are sanitised (see `Bonfire.Files.MediaEdit.sanitize_svg/0`) and rasterised for consumers that require a bitmap.

# `async`

# `attach`

# `blurhash`

# `blurred`

# `filename`

# `max_size`

Returns the maximum width and height of a raster instance icon.

# `permanent_url`

# `prefix_dir`

Returns the storage directory used for instance icons.

# `prepare`

# `remote_url`

# `storage_dir`

# `upload`

# `validate`

# `versions`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
