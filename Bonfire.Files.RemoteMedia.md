# `Bonfire.Files.RemoteMedia`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/remote_media.ex#L1)

The local cache of remote media: the files of remote attachments are stored here instead of being linked to at their origin, where `Bonfire.Files.RemoteMediaPresets` says so.

An incoming attachment first becomes a row that links to its origin (as always); `queue/2` then queues one job for each such row that the presets keep here, which stores the file on that same row (see `Bonfire.Files.RemoteMediaWorker`). Until it is stored, such a row is pending (see `mark_pending/2`): a page shows a link to its origin instead of loading it.

# `mark_pending`

Marks, in memory only, each row (or each of a list of them) that is to be stored here and is not yet, so that a page shows it as a link to its origin (see `pending?/1`): it needs a file, was made after this instance recorded its cutoff, and the presets keep it here in the `scope` of the object it is shown with. A nil or unknown scope marks nothing.

# `needs_file?`

Whether a row is a link to a remote file with nothing stored, and a media type that has a definition: a row that needs a file. A row found by URL that holds a stored file (of the same definition, see `Media.reusable?/2`) needs none.

# `pending?`

Whether a row was marked by `mark_pending/2` and still has no file.

# `queue`

Queues a job for each Media row in `uploaded_media` (a row, or a list of them, possibly nested and holding `nil`) that is a link to a remote file with nothing stored, whose media type has a definition (a link preview has none), and that the presets keep here in the given `:scope` (`:direct`, `:non_public` or `:public`; without one, or with an unknown one, nothing is queued).

  With the `:user_id` option, each job carries it as `user_id` in its args: the local user the file is for, so the job shows on that user's own status page. The worker ignores it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
