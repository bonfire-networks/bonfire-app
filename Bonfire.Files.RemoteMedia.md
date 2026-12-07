# `Bonfire.Files.RemoteMedia`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/remote_media.ex#L1)

The local cache of remote media: the files of remote attachments are stored here instead of being linked to at their origin.

An incoming attachment first becomes a row that links to its origin (as always); `queue/1` then queues one job for each such row, which stores the file on that same row (see `Bonfire.Files.RemoteMediaWorker`). For now it is used for the attachments of incoming direct messages only.

# `queue`

Queues a job for each Media row in `uploaded_media` (a row, or a list of them, possibly nested and holding `nil`) that is a link to a remote file with nothing stored, and whose media type has a definition (a link preview has none). Returns the results of the inserts.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
