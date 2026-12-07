# `Bonfire.Files.RemoteMediaWorker`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/remote_media_worker.ex#L1)

Stores the file of one remote attachment on its row (see `Bonfire.Files.cache_remote/2`). One job per row, in a queue of its own, so a slow origin holds no other work. A failed fetch is not tried again: the row stays a link to its origin.

# `definition_timeout`

The most a job for a file of this definition may take, in milliseconds: the fetch deadline for its max size, the time of each of its versions, and the time to store a file of its max size at the minimum rate (`:remote_media_min_store_rate`, bytes per second).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
