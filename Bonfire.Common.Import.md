# `Bonfire.Common.Import`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/import/import.ex#L1)

Importing data into Bonfire: the framework that extensions hook into with `Bonfire.Common.ImportModule`.

A source stages a file (eg. an account archive) and lists what it offers; the picked items become jobs of this Oban worker, one per item, on the `import` queue; each job is done by the extension that declares its op. Every source's jobs share this worker, queue and args shape (`op`, `user_id`, `identifier`), so they all show in the same import status page.

Jobs run as federation jobs do (`ActivityPub.Federator.Worker.run_job/2`): one that is rate limited waits and goes on, which costs it no attempt, and one refused (eg. an account of an instance we don't federate with) is cancelled with the reason, which the status page shows. So an op's `perform_import` should return the reason it was given (through `handle_error/3`), not a text of its own.

# `activitypub_kind`

Whether the page unfurled says it is about an account (`:account`) or something else (`:post`), from its `og:type` (`profile`) and its JSON-LD types (`Person`, `ProfilePage`, `Organization`...). It reads only what the page gave, and fetches nothing.

Limitation: a page that declares neither is taken for a post.

# `activitypub_link`

The ActivityPub object a link points at, when what `detect_link/2` unfurled for it says so: its `application/activity+json` (or `application/ld+json` with the ActivityStreams profile) alternate link, or the link itself when it answered with one of those types. Nil otherwise.

Limitation: it only reads what the page declares, so a fediverse page that doesn't link its object (or builds the link with JavaScript) isn't found; it doesn't check the object exists.

# `archive_source`

The registered source for `type`, matched by name so a string from a form never becomes an atom, else `Bonfire.Common.Import.CSVSource` for a CSV list type (see `csv_type/1`). Nil when there's none.

# `archive_sources`

The sources a whole file can be staged from, as `[key: module]`: every enabled module adopting `Bonfire.Common.ImportModule` that declares a key in `import_source/0` (eg. `:wordpress`), so an extension adds a source just by adopting the behaviour.

# `csv_op`

The import op that the rows of a CSV list type go to (eg. `"blocks_import"` for `:blocks`), or nil.

# `csv_type`

The CSV list type that `type` names (eg. `:blocks`), as an atom or the string a form sends, matched by name so a string never becomes an atom. Nil when it names none.

# `detect_link`

Finds which import sources can read a pasted link, best first, downloading and unfurling it once.

The link is fetched like `stage_archive/3` fetches one (through `Bonfire.Common.HTTP`, which refuses private addresses, capped at the upload limit; `webcal://` is fetched as `https://`) except that a web page is accepted, and kept in a temp file. It is unfurled from that file (`Unfurl.unfurl_html/3`, with no favicon or oEmbed request, so `oembed` is nil), and each source adopting `Bonfire.Common.ImportModule` with `detect_link/2` is asked to claim it with the result (see that callback).

Returns `{:ok, matches}`, each `%{source:, label:, score:, link:, body_path:, headers:, unfurled:, page_unfurled:}`: the source's key and label, its score, the link to stage with it, and, when that link is the pasted one, the downloaded file, its response headers and what unfurl read from it, to stage from with `stage_archive/3`'s `body_path:`, `body_headers:` and `unfurled:` (so no second request). `page_unfurled` is what unfurl read from the pasted page, on every match: for a match whose link is another one (a feed, a venue's client link) `unfurled` is nil and only `page_unfurled` is set, so a source can read hints from the page it was found on. `[]` when no source claims the link. The files are in a staging dir that is removed after the usual retention, or sooner by removing the dir of `body_path`; with no match it is removed at once.

Option `sources:` (`[key: module]`) asks only those, instead of every one of `archive_sources/0`.

Costs one request for the pasted link. Each match whose link is another one costs its own request when it is staged. Limitations: a source without `detect_link/2` is never returned, so choose it with the type dropdown instead; a page that builds its content in JavaScript shows only what its HTML holds; only the pasted link is read, never what it links to, apart from what a source asks to stage.

# `enqueue_many`

Queues one job of `op` per identifier, for `scope` (a user id, or `"instance_wide"`), each carrying `extra_args`. Returns how many were queued and how many failed to.

`priority:` is Oban's (a lower number runs first, default 1), eg. 0 for an outbox's posts, so someone moving here sees their own posts before their likes, bookmarks and other lists come in.

`unique:` is Oban's too, eg. `[keys: [:op, :identifier], states: [:available, :scheduled], period: :infinity]` so a job already waiting isn't queued twice.

# `handle_error`

Logs an item that failed to import, and returns the error for its job: a reason given as a code (eg. `{:error, :not_allowed}`) or a refusal stays as it is, so the job can go by it (see `perform/1`), anything else becomes its message.

# `import_from_csv_file`

Import follows, ghosts, silences, blocks, bookmarks, circles, likes or boosts from a CSV file.

## Examples

    iex> import_from_csv_file(:following, scope, "path/to/file.csv")

# `import_staged`

Imports the picked items of a staged import into `scope` (a user): the source materializes them as jobs (see `Bonfire.Common.ImportModule.materialize/3`), which are queued here.

`only:` takes keys from `staged_items/1`, and anything not offered there as importable is refused. The staged dir comes from `staged` as the server kept it, never from the form. Other `opts` (the items' options, eg. `include_boosts:`) are passed on to the source. A person's import goes through `queue_import/4`, which runs this in a job.

`scope: :instance_wide` imports for the whole instance instead: only the keys of `instance_wide_types/0` are taken, only jobs that block are queued, and only when `scope` (the user importing) may block for the instance; the jobs name no user. Its `keep_importing:` keeps the link for the instance (see `Bonfire.Social.Import.Subscriptions.subscribe/2`).

Returns, for each item key, how many of its jobs were queued and how many failed to (`%{ok: n, error: n}`), what the source did itself (eg. `profile:`), what's left out (`skipped:`, the items that can't be imported then what the source left out) and anything that came in differently (`notes:`).

# `instance_admin?`

Whether `user` is an instance admin: allowed to configure the instance, as its settings pages check.

# `instance_wide_types`

The import types that can be imported for the whole instance (block lists), by someone who may block for the instance.

# `link_only?`

Whether a source can only be staged from a link: it has `stage_link/2` and no `stage/1`. `type` is a source's key (an atom, or the string a form sends) or its module.

Limitations: found by reflection on the loaded module, so a type that names no enabled source, and nil, are not link-only (false); a source that has both, or neither, isn't either. Alternative for a source that takes a file as well as a link: give it both functions.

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

`keys` are the picked items' keys, and `ticked` the values of the options ticked (see `Bonfire.Common.ImportModule.t:item/0`), both as the form sent them. `fields` is a map of the picker's text fields for this source, as the form sent them (string keys); only `"booking_site"` and `"interval"` (how often a kept link is checked, in minutes) are read, blank values are left out, and the source takes each as an option of its name (eg. `booking_site:`). Limitation: the fields are a fixed list here, so another source's field needs a change to it. Returns `{:ok, job}`, or an error when nothing importable was picked.

`opts`: `scope: :instance_wide` imports for the whole instance (see `import_staged/3`), checked here and again when the job runs, so a job queued by someone who may no longer block for the instance does nothing.

# `stage_archive`

Checks an uploaded account archive zip and lists what it holds (see `staged_items/1`), without importing anything yet.

# `stage_archive`

Stages the file at `path`, or the one `{:url, link}` points to, with the source registered as `type` (a key of `archive_sources/0`, as an atom or as the string a form sends).

A link is fetched to a temp file, which the source stages as it does an upload, and which is removed after. It is fetched through `Bonfire.Common.HTTP`, which refuses private addresses, and is capped at the upload limit (`[Bonfire.UI.Social.ImportLive, :max_upload_size]`). `webcal://` is fetched as `https://`, and Google Calendar's `calendar/render?cid=<link>` as its `cid`.

Option `headers:` (a list of `{name, value}`) is sent with a link's request, as a sync sends `If-None-Match` and `If-Modified-Since`; a link that answers `304 Not Modified` then gives `{:ok, :not_modified}`.

Option `body_path:` (a match of `detect_link/2`) stages from that already downloaded file instead of fetching the link again; `body_headers:` (its response headers, as `detect_link/2` returns them) give the staged import its `etag` and `last_modified`, and `headers:` has no use. The file is left where it is for the caller to remove. A source that stages from the link itself (`stage_link/2`) ignores them, and is given option `unfurled:` (the match's, from `detect_link/2`) to read instead of fetching the page again. `unfurled:` is always the unfurl of the link being staged. When that link was found on a pasted page (a match whose link is not the pasted one), the page's unfurl is given as option `page_unfurled:` instead, for a source that reads a hint from the page (eg. a ticket site); a source that stages from its own link has no use for it, and it is not kept in the staged import's options.

Limitations: a link that needs a login (eg. Facebook's export link) answers a web page, which is refused; the file is only checked by the source, not by its type; there is no way to send a login, and `headers:` is ignored for an uploaded file.

# `stage_detected`

Detects which sources can read a pasted link (`detect_link/2`) and stages each of them, so the person can pick among what every one offers.

Returns `{:ok, %{staged: staged_list, fediverse: link}}`: `staged_list` is best match first, each as `stage_archive/3` returns it plus `detected: %{label:, best?:, link:}` (the source's label, whether it is the best match, whose items are the ones to tick by default, and the pasted link, which a kept link is listed under), `[]` when no source reads the link; `fediverse` is `%{link:, kind:}` for the link's ActivityPub object (`activitypub_link/1`, `activitypub_kind/1`), or nil; nothing is fetched or created for it. When no source reads the link and none is a fediverse object, it is the error of the first match that failed to stage, if any. A match that fails to stage while another succeeds is left out (and logged). The pasted link's downloaded file is removed once they are staged. Options go to `detect_link/2`.

Costs one request for the pasted link, then what each match's staging costs: none for a source staging from the pasted link (it is staged from the file already downloaded), one for a feed a page links, two for a Spektrix venue. All of them run before the person picks. Limitation: the matches are staged one after the other.

# `stage_link_or_detect`

Stages the link with the picked source (`type`, as `stage_archive/3`), and when that finds nothing, with every other source that claims it (`stage_detected/2`).

The picked source finds nothing when it returns an error or stages no item that can be imported. Then the other sources are asked: when any of them stages something, returns `{:ok, %{staged: list, fediverse: link, picked: label}}` as `stage_detected/2` does, with `picked` the label of the picked source. When none does, returns what the picked source returned, so its own error is the one shown. When the picked source stages something, returns it as `stage_archive/3` does. `opts` go to the picked source's `stage_archive/3`.

Limitations: the link may be fetched twice, once by the picked source and once by detection; the picked source's error is not shown when another source can read the link; a fediverse object at the link is not offered, only sources that stage. Alternative to read a link with no type picked: `stage_detected/2`.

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
