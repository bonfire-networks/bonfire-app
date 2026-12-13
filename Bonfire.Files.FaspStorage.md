# `Bonfire.Files.FaspStorage`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/fasp_storage.ex#L2)

The Entrepot storage of a file that a media provider (a FASP with `rms`) holds for us. A `Bonfire.Files.Media` row gets a locator for it (`id` is `<Peer id>/<request_id>` of the hold, see `Bonfire.Files.Fasp.locator_id/1`) when its hold turns `:ok` (see `Bonfire.Files.Fasp.check_hold/1`), so pages show it as a file and `/files/redir` resolves it as it does any locator.

The file is not here: it is served by the provider at a URL we sign (`Bonfire.Files.Fasp.public_url/1`), and read from there. Nothing is stored through this module: the provider fetches the original itself.

Limits: a provider that has since lost the file is not noticed (the URL is built, not checked); the locator's `id` names the provider and the hold's request id, so providers that issue the same request id are told apart, and an id that is only a request id (none was ever stored) answers `nil`; deleting a locator does nothing here (asking the provider to delete is a separate step); there are no versions, only the original.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
