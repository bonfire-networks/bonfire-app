# `Bonfire.Files.InlineMedia`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/inline_media.ex#L1)

Media an author places in an object's body, rather than only attaching it.

An image is placed with `![](url)`, and a player (or an image) with its bare URL alone on a line, where `url` is the media's `Bonfire.Files.inline_url/1`. The media is still attached to the object, for boundaries and federation. It's found by comparing its URL with the body, so it can be left out of the attachment list and rendered where it sits (see `Bonfire.Common.Text.markdown_parts/3`).

# `absolute_url`

A URL as `Bonfire.Files.inline_url/1` gives it: a body stores our own links as paths (`/files/redir/…`, see `Bonfire.Common.URIs.normalise_local_links`), so a path is made absolute against this instance.

# `embeds_as_links`

Turns each player in `html` (`<iframe>`, `<video>`, `<audio>`, with a `src` of their own or in a `<source>`) into a link to it, where it was, since the sanitiser drops players: the body keeps their place. Returns the HTML and the players' URLs, in order. Only web addresses: a `javascript:` or relative source leaves nothing, as before. Used for incoming remote bodies and by the WordPress import.

# `inline_ids`

The ids of the media in `media_list` that `body` places inline: the media's URL is alone in a paragraph, or is the source of an image anywhere in the body (an image shows once, wherever it sits). A link to it in the middle of a sentence isn't.

A body's `/files/redir/<storage>/<id>` URL names the media whose file has that `id`, whatever `<storage>` is among the names `Bonfire.Files.redir_storage_names/0` lists: the file may have moved to another storage since the body was written (see `Bonfire.Files.move_to_storage/3`). Limits: a body naming a key since removed from config doesn't match; only the `/files/redir` form is matched this way, any other URL (a remote media's, a link, a URL the row was fetched from) must be equal to one of the media's; and the `id` must be the whole one, not the start of a longer one. Alternative: write the body with the media's current `Bonfire.Files.inline_url/1`.

# `placed`

Which of `media` (attachment rows or `Media`) `body` places, so they're left out of the attachment list and rendered where they sit: any whose URL is in the body, a file or a link alike. A link in a sentence then has no card (until links get previews on hover).

Only compares URLs, with no parse and no query: cheap enough to run on every render. A `/files/redir/<storage>/<id>` URL matches the media with that file `id` whatever the storage, the same limits as `inline_ids/2`.

# `referenced_media`

The existing media that `body` names by its URL (alone in a paragraph, or as an image's source), which `current_user` may see (`Bonfire.Files.Media.visible?/2`): eg. an image dragged into the composer from a post. Attached to the new object (by `Bonfire.Files.Acts.AttachMedia`), it shows there as media rather than as a plain image. A URL that isn't of an existing media, or of one `current_user` may not see, stays as it is.

# `split`

One pass over `media` (attachment rows or `Media`) and the `body` they're attached with, by where the body is actually cut, for rendering each placed media where it sits and listing the rest:

- `parts`: the body cut at each media URL that ends a line (`Bonfire.Common.Text.markdown_parts/3`, and `html_parts/3` for an HTML body, with `opts` as the body is rendered), or nil when no media URL is in the body at all, so it isn't parsed.
- `inline_media`: the media the body places, by each URL a body can have for it (as `url_map/2`): each one it's cut at, and each image it shows by its source wherever it sits, since that image shows once.
- `unplaced`: the rest of `media`, for the attachment list. A link in the middle of a sentence isn't cut, so its card stays in the list.

Each media's URLs (including the `/files/redir` ones the body holds under another storage, see `inline_ids/2` for the limits) are computed once, and the cheap string check of `placed/2` only decides whether the body is cut at all.

# `swap_upload_refs`

The composer places a file it hasn't uploaded yet as `![](upload:<ref>)`, `<ref>` being its upload entry's. At publish, once the files are stored, each becomes the image of the stored media in `media_by_ref` (`{ref, media}` pairs, or a map), at its `Bonfire.Files.inline_url/1`. The image of a ref with no stored media (its file was removed before publishing) is dropped.

# `url_map`

The media `body` places (see `placed/2`) by each URL a body can have for it (absolute, and as a local path, and the `/files/redir/<storage>/<id>` ones the body holds under another storage, see `inline_ids/2` for the limits), for rendering each where it sits.

# `url_map_for`

The attached media of `activity` or `object`, the first that has any, in the same order `Bonfire.UI.Social.ActivityLive` reads them for its attachment list, and what `object`'s body places among them (see `url_map/2`).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
