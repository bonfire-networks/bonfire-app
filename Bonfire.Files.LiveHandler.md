# `Bonfire.Files.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/web/files_live_handler.ex#L1)

# `handle_event`

# `handle_progress`

# `maybe_allow_upload`

As `Phoenix.LiveView.allow_upload/3`, for a component's `update/2`, which also runs when the page around it changes: that raises while there is a file on its way (or one that was refused), so the upload then stays as it is. Also follows the upload, to tell the page (see `uploading_fn` of the upload components) and the person how it goes.

# `set_fallback`

# `sigil_p`
*macro* 

# `upload_error_message`

What to say about one of `Phoenix.Component.upload_errors/2`.

# `upload_failed_message`

What to say when a file didn't arrive.

# `uploading?`

Whether a file is on its way, given an upload's config (eg. `@uploads.banner`): one that was refused, that failed, that is being replaced, or that has arrived isn't, and neither is one over the limit, as LiveView keeps those but never sends them.

    iex> Bonfire.Files.LiveHandler.uploading?(%{max_entries: 1, errors: [], entries: [%{ref: "0", done?: false, cancelled?: false}]})
    true

    iex> Bonfire.Files.LiveHandler.uploading?(%{max_entries: 1, errors: [], entries: [%{ref: "0", done?: true, cancelled?: false}, %{ref: "1", done?: false, cancelled?: false}]})
    false

    iex> Bonfire.Files.LiveHandler.uploading?(%{max_entries: 1, errors: [{"0", :too_large}], entries: [%{ref: "0", done?: false, cancelled?: false}]})
    false

---

*Consult [api-reference.md](api-reference.md) for complete listing*
