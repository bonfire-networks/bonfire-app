# `Bonfire.Common.Import.CSVSource`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/import/csv_source.ex#L1)

Stages a CSV list (follows, blocks, ghosts, silences, bookmarks, circles, likes or boosts, see `Bonfire.Common.Import.csv_type/1`), uploaded or from a link, so what it holds is shown before anything is imported, as for any other source of `Bonfire.Common.ImportModule`.

It declares no `import_source/0`, since it reads several types: `Bonfire.Common.Import.archive_source/1` gives it for any CSV list type, and `Bonfire.Common.Import.stage_archive/3` calls `stage/2` with the type. The staged import keeps the type as `type`, which its jobs and kept links name.

A blocks list in Mastodon's blocklist format (a `#domain,#severity,...` header) is split by severity: `suspend` is blocked, `silence` is silenced, and `noop` is left out.

A sync of a kept block list (`sync: true` in `materialize/3`) leaves out the domains already blocked as it says, for the instance or for the person (see `Bonfire.Federate.ActivityPub.Instances.blocked_domains/3`). Handles and profile links are queued again each time.

Limitations: `materialize/3` holds each item's identifiers in memory, as `t:Bonfire.Common.ImportModule.job/0` takes a list; a domain that leaves a kept list is not unblocked (no `sync_gone/3`).

# `materialize`

One job per picked item, with the item's rows as its identifiers and its op from `Bonfire.Common.Import.csv_op/1`. The rows are read back from the staged dir, never from the form.

# `stage`

Reads the CSV list at `path` as `type` (an atom of `Bonfire.Common.Import.csv_type/1`), one row at a time, and writes each row to a new staged dir, so a large file is never held in memory.

The first row is left out when it is a header: when it starts with `#`, or none of its cells has a `.` or `@` (eg. the export's `Account address`). A list with no header keeps its first row. A row starting with `#`, a blank row, and an identifier with a `*` (an obfuscated domain) are left out; a circles row needs two cells, the circle and the handle.

Returns the staged import, with one item per op its rows go to (two for a Mastodon blocklist with silenced domains) and a summary line for each row left out, or an error when the file isn't a CSV list.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
