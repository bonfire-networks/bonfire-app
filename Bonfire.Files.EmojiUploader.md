# `Bonfire.Files.EmojiUploader`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/definitions/emoji_uploader.ex#L2)

Uploader for custom emoji. An image bigger than `max_size/0` is shrunk to fit it and stripped of its metadata (a GIF or WebP keeps its frames). One that fits is stripped of its metadata without being re-encoded where `gifsicle` (GIF) or `webpmux` (WebP) is available, else it is stored as it is. SVG is sanitised (see `Bonfire.Files.MediaEdit.sanitize_svg/0`).

# `add_emoji`

# `archive_emoji`

# `async`

# `attach`

# `available`

The custom emojis to offer in a picker, by name: the ones `list/1` returns, without the archived and deleted ones.

# `blurhash`

# `blurred`

# `delete_emoji_permanently`

# `filename`

# `list`

# `list_for`

# `max_size`

The width and height (in pixels) an emoji is shrunk to fit within.

# `media_put_setting`

# `permanent_url`

# `prefix_dir`

# `prepare`

# `prepare_meta`

# `prepare_setting`

# `preset_size`

The `{width, height}` an upload is resized to exactly (a cover preset), or `nil` where it is only fitted within a box.

# `put_setting`

# `remote_url`

# `storage_dir`

# `transform`

# `upload`

# `validate`

# `versions`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
