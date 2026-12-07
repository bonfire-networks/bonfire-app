# `Bonfire.Files.OriginalHash`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/original_hash.ex#L1)

The hash of the bytes of an uploaded file, as it arrived and before any transformation, recorded in the Media's `metadata["original_hash"]` so a later upload of the same bytes can reuse the file already stored.

The value is `"<algorithm>:<lowercase hex>"`. The algorithm and the encoding are set in this module only: a row written earlier keeps the prefix it was written with.

# `of_file`

The hash of the file at `path`, read in chunks so a big file is never loaded whole. `{:error, reason}` if it cannot be read.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
