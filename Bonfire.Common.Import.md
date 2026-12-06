# `Bonfire.Common.Import`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/import/import.ex#L1)

Importing data into Bonfire: the framework that extensions hook into with `Bonfire.Common.ImportModule`.

A source stages a file (eg. an account archive) and lists what it offers; the picked items become jobs of this Oban worker, one per item, on the `import` queue; each job is done by the extension that declares its op. Every source's jobs share this worker, queue and args shape (`op`, `user_id`, `identifier`), so they all show in the same import status page.

# `archive_source`

The registered source for `type`, matched by name so a string from a form never becomes an atom. Nil when there's none.

# `archive_sources`

The sources a whole file can be staged from, as `[key: module]`: every enabled module adopting `Bonfire.Common.ImportModule` that declares a key in `import_source/0` (eg. `:wordpress`), so an extension adds a source just by adopting the behaviour.

# `enqueue_many`

Queues one job of `op` per identifier, for `scope` (a user id, or `"instance_wide"`), each carrying `extra_args`. Returns how many were queued and how many failed to.

`priority:` is Oban's (a lower number runs first, default 1), eg. 0 for an outbox's posts, so someone moving here sees their own posts before their likes, bookmarks and other lists come in.

`unique:` is Oban's too, eg. `[keys: [:op, :identifier], states: [:available, :scheduled], period: :infinity]` so a job already waiting isn't queued twice.

# `handle_error`

Logs an item that failed to import, and returns the error for its job.

# `import_from_csv_file`

Import follows, ghosts, silences, blocks, bookmarks, circles, likes or boosts from a CSV file.

## Examples

    iex> import_from_csv_file(:following, scope, "path/to/file.csv")

# `import_staged`

Imports the picked items of a staged import into `scope` (a user): the source materializes them as jobs (see `Bonfire.Common.ImportModule.materialize/3`), which are queued here.

`only:` takes keys from `staged_items/1`, and anything not offered there as importable is refused. The staged dir comes from `staged` as the server kept it, never from the form. Other `opts` (the items' options, eg. `include_boosts:`) are passed on to the source. A person's import goes through `queue_import/4`, which runs this in a job.

Returns, for each item key, how many of its jobs were queued and how many failed to (`%{ok: n, error: n}`), what the source did itself (eg. `profile:`), what's left out (`skipped:`, the items that can't be imported then what the source left out) and anything that came in differently (`notes:`).

# `instance_admin?`

Whether `user` is an instance admin: allowed to configure the instance, as its settings pages check.

# `list_op`

The import job op for a list a source holds, by the list's key (eg. `:following`, `:ghosted`, `:likes`), or nil.

# `make_staging_dir`

Makes a new, empty dir for a source to stage an import in, under the configured `archive_dir`. The caller queues its cleanup with `enqueue_archive_cleanup/1` once staging succeeds.

# `offered_options`

The options `item` offers `user` (see `Bonfire.Common.ImportModule.t:item/0`): an option only for instance admins is left out for anyone else.

# `op_handler`

The enabled module that does `op`, among those declaring it in their `import_ops/0`. Nil when there's none.

# `op_label`

What the import status page calls `op`: its handler's label, or nil.

# `op_phrase`

What the import status page says one of `op`'s jobs is doing: its handler's phrase, else its label, else nil. Picked by op, never by matching a label, since labels are translated.

# `parse_list`

The identifiers in a list file (handles or URLs, one per row, in the first column), as the CSV upload and an archive's lists both hold them.

# `parse_pairs`

The `{circle name, handle}` pairs in a circles file.

# `perform`

Performs a queued import job: its op is done by the extension declaring it (see `op_handler/1`), for the user who queued it, or instance-wide.

## Examples

    iex> perform(%{args: %{"op" => "follows_import", "user_id" => "user1", "identifier" => "id1"}})
    :ok

    iex> perform(%{args: %{"op" => "blocks_import", "user_id" => "instance_wide", "identifier" => "id1"}})
    :ok

# `queue_import`

Starts importing the picked items of a staged import into `user`'s account, in the background: saves `staged` in its dir and queues one job that prepares the import (see `perform/1`), which then queues the items' jobs. So a slow source (many authors' users to make, a live fetch) never holds up the person who clicked.

`keys` are the picked items' keys, and `ticked` the values of the options ticked (see `Bonfire.Common.ImportModule.t:item/0`), both as the form sent them. Returns `{:ok, job}`, or an error when nothing importable was picked.

# `stage_archive`

Checks an uploaded account archive zip and lists what it holds (see `staged_items/1`), without importing anything yet.

# `stage_archive`

Stages `path` with the source registered as `type` (a key of `archive_sources/0`, as an atom or as the string a form sends).

# `staged_dir`

The dir on our server holding a staged import's files.

# `staged_dir?`

Whether `dir` is a dir `make_staging_dir/0` made, so a job's args can't point an op at files anywhere else.

# `staged_items`

What a staged import offers, each with `key`, `label`, `count`, `importable?` and the `reason` when it isn't.

# `staged_summary`

What importing a staged import will do, said before it's started (eg. what's left out, what's already imported), as `%{key:, reason:}` lines.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
