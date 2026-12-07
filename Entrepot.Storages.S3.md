# `Entrepot.Storages.S3`
[🔗](https://github.com/bonfire-networks/entrepot/blob/main/lib/storages/s3.ex#L1)

# `clonable?`

Whether two sets of options point to the same endpoint with the same credentials, so that S3 itself can copy a file from one bucket to the other (`clone/3`). If not, the file has to be read and written through this server.

Each argument is merged over the app's S3 config first.

# `clone`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
