# `Bonfire.Common.Import.Zip`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/import/zip.ex#L1)

Reading an uploaded zip for an import source (see `Bonfire.Common.ImportModule`), safely: the zip comes from the person uploading it, so every entry name is checked, and the whole sized, before anything is read, and only the entries a source asks for are ever read or extracted.

The limits are `max_archive_entries` and `max_archive_size` in `Bonfire.Common.Import`'s config, which the runtime config sets from `IMPORT_ARCHIVE_MAX_ENTRIES` and `IMPORT_ARCHIVE_LIMIT`.

# `check_entries`

Checks the entries of `table/1` before anything is read: every name must stay inside a folder once extracted, no name may appear twice, and the whole must fit the limits.

# `extract`

Extracts `names` (relative to the folder `root` inside the zip) into `dir` as the zip has them, and returns the folder where they're found by their relative names. Only regular files are kept, so a link inside the zip can't point the importer at another file on our disk.

# `read_entries`

Reads `names` (relative to the folder `root` inside the zip) into memory, returned by those relative names.

# `table`

The files in the zip at `zip_path`, as `{name, uncompressed size}`, leaving out directories (only prefixes of the names under them).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
