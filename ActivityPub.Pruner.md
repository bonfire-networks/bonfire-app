# `ActivityPub.Pruner`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/pruner.ex#L1)

Prunes old remote data from the database. Our own (local) Tombstones and Deletes are kept, so an object of ours that was deleted still answers with its Tombstone.

`prune_all/1` runs, in order: `prune_objects/1` (old remote objects, then the activities left pointing at nothing), `prune_deletes/2`, `prune_stale_follow_requests/2`, `prune_undos/2`, `prune_removes/2` and `prune_tombstones/2`. `PruneDatabaseWorker` runs it.

Every delete runs in batches: each statement removes at most `batch_size` rows and commits on its own, and the loop stops when a batch comes back short. The size is the `batch_size:` option, else `config :activity_pub, :instance, prune_batch_size: n` (default 10000). One statement over a big table can run longer than the database's `statement_timeout`, which cancels it and rolls back all of it, so the table would only keep growing.

Limitations:
- A run that stops part way (an error, a restart, a timeout of one batch) keeps what its earlier batches pruned, and the next run continues from there.
- Rows are not locked between batches: one stored or updated meanwhile is judged by the next batch, or the next run.
- Each function logs how many rows it pruned. Pick a `batch_size` small enough that one batch finishes well within `statement_timeout`.

# `prune_all`

Runs all the prunes with `cutoff_days` as the retention of posts (and of the other kinds of rows when given), or the configured retentions when `nil`.

See `prune_objects/1`, `prune_deletes/2`, `prune_stale_follow_requests/2`, `prune_undos/2`, `prune_removes/2` and `prune_tombstones/2`. Each deletes in batches, and a failure in one stops the run: what earlier batches and earlier prunes deleted stays deleted.

# `prune_deletes`

Deletes, in batches, the remote Delete activities stored more than `cutoff_days` ago (default `[:instance, :remote_misc_retention_days]`, 10). Our own (local) Deletes are kept, as the record of what we deleted. Returns the number deleted. Option `:batch_size`: see the module doc.

# `prune_objects`

Deletes the remote objects that were last stored more than `:remote_post_retention_days` ago (option, else `[:instance, :remote_post_retention_days]`, default 30), in batches. Local objects, and those whose actor is on this instance, are kept. Returns the number of objects deleted.

Options:
- `:keep_threads`: delete a thread (the rows sharing a `context`) only when its newest row is old and none of its rows is local.
- `:keep_non_public`: keep non-public posts. Without `:keep_threads` only rows addressed (`to` or `cc`) to the public collection are deleted. With it, a thread holding a non-public Create is kept whole.
- `:prune_orphaned_activities`: afterwards also run `prune_orphaned_activities/1`.
- `:batch_size`: rows per statement, see the module doc.

A run interrupted part way keeps what earlier batches deleted. Limitation: with `:keep_threads`, each batch re-evaluates the thread grouping over the table, so it is slower per batch than the plain path.

# `prune_orphaned_activities`

Deletes, in batches, the remote activities whose `object` (a single id, or a list of ids) is neither stored as an object nor as an activity any more, ie. what `prune_objects/1` left pointing at nothing. Returns the number of activities deleted.

Option `:batch_size`: rows per statement. Limitation: the two shapes of `object` (a string, a list) are two passes, so a run interrupted between them leaves the second for the next run. Each batch runs the joins again, so it is slow on a big table.

# `prune_removes`

Deletes, in batches, the Remove activities stored more than `cutoff_days` ago (as `prune_deletes/2`). Returns the number deleted.

# `prune_stale_follow_requests`

Deletes, in batches, the rejected Follow requests stored more than `cutoff_days` ago (as `prune_deletes/2`). Returns the number deleted.

# `prune_tombstones`

Deletes, in batches, the remote Tombstones stored more than `cutoff_days` ago (as `prune_deletes/2`). Our own (local) Tombstones are kept, so an object of ours that was deleted keeps answering with its Tombstone rather than as unknown. Returns the number deleted.

# `prune_undos`

Deletes, in batches, the Undo activities stored more than `cutoff_days` ago (as `prune_deletes/2`). Returns the number deleted.

# `remove_embedded_objects`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
