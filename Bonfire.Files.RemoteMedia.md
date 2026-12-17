# `Bonfire.Files.RemoteMedia`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/remote_media.ex#L1)

The local cache of remote media: the files of remote attachments are stored here instead of being linked to at their origin, where `Bonfire.Files.RemoteMediaPresets` says so.

An incoming attachment first becomes a row that links to its origin (as always); `queue/2` then queues one job for each such row that the presets keep here, which stores the file on that same row (see `Bonfire.Files.RemoteMediaWorker`). Until it is stored, such a row is pending (see `mark_pending/2`): a page shows a link to its origin instead of loading it.

# `held_by`

The ids, among `media_ids`, of the media that already have a hold with the peer `peer_id` (a hold's `id` is its media's id), whatever its status.

# `mark_pending`

Marks, in memory only, each row (or each of a list of them) that is to be stored here and is not yet, so that a page shows it as a link to its origin (see `pending?/1`): it needs a file, was made after this instance recorded its cutoff, and the presets keep it here in the `scope` of the object it is shown with. A nil or unknown scope marks nothing, and so does a row that carries `stays_link_key/0` (its saver chose to keep it as a link).

# `needs_file?`

Whether a row is a link to a remote file with nothing stored, and a media type that has a definition: a row that needs a file. A row found by URL that holds a stored file (of the same definition, see `Media.reusable?/2`) needs none.

# `pending?`

Whether a row was marked by `mark_pending/2` and still has no file.

# `pending_link_url`

The URL a page links a pending row (`pending?/1`) to: for a row a media provider is to store, our `/files/redir/remote/<media id>` URL (following it checks the provider on demand and lands on its copy, or on the origin or a placeholder as the kind's `fallback_<kind>` says, so the origin is contacted only on a click), else the row's origin.

Limits: it reads the mark that `mark_pending/2` set in memory, so a row that was not marked gets its origin; the redir URL needs the `remote` lookup storage (see `Bonfire.Files.redir_url/2`, which has it without config unless config sets its own `remote`); the URL is a path, not absolute.

# `queue`

Queues a job for each Media row in `uploaded_media` (a row, or a list of them, possibly nested and holding `nil`) that is a link to a remote file with nothing stored, whose media type has a definition (a link preview has none), and that the presets keep here in the given `:scope` (`:direct`, `:non_public` or `:public`; without one, or with an unknown one, nothing is queued).

  With the `:user_id` option, each job carries it as `user_id` in its args: the local user the file is for, so the job shows on that user's own status page. The worker ignores it.

  A row that the presets give to a media provider (`:fasp_cache`) gets no local job: no file is stored here for it. With the `:ap_id` option (the AP id of the post), one job per provider is queued instead, with args `peer_id` (the AP Peer's id of the provider, the `id` of its stored row), `ap_id` and `media_ids` (every row of this call that provider takes and does not hold yet). Limits: without `:ap_id` such rows get no job, and the provider's answer, and the fallback when it fails, are for the job to handle (`Bonfire.Files.RemoteMediaWorker`).

# `queue_local`

Queues the local job (`Bonfire.Files.RemoteMediaWorker`) that stores the file of one row here, whatever the presets say, and returns the inserted job. For a row a provider did not keep (`Bonfire.Files.Fasp.check_hold/1`, after a rejection): `queue/2` would send such a row back to the provider, since the presets still give it to one. It checks nothing: the row's fallback knob (`RemoteMediaPresets.fallback/1`) and whether it needs a file are for the caller; the worker stores nothing for a row that is not a link to a remote file. Alternative: `queue/2` for rows the presets keep here.

# `stays_link_key`

The metadata key a row carries (set to `true`, saved with the row) when whoever saved it chose to keep it as a link to its origin: `mark_pending/2` leaves such a row alone, so a page loads the file from its origin whatever the presets say. Limit: it stops only the marking of a page, not `queue/2` or `queue_local/2`, which the caller doesn't call for such a row.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
