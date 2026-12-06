# `Bonfire.Files.Acts.AttachMedia`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/acts/attach_media_act.ex#L1)

Saves uploaded files as attachments to the post.

Act Options:
  * `:changeset` - key in assigns to find changeset, required
  * `:attrs` - epic options key to find the attributes at, default: `:post_attrs`.
  * `:uploads` - epic options key to find the uploaded media objects at, default: `:uploaded_media`.

# `cast`

# `resolve_media`

The Media for an item of `uploaded_media`, as a list: a Media as is, or a map with an `href` saved as a link to that URL (by `current_user`, nothing is downloaded); else none.

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
