# `mix bonfire.localise.tx_config`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/mix_tasks/localise/tx_config.ex#L1)

Points each resource in the committed `.tx/config` whose domain a path dep keeps (the extensions and forks in `config/deps.path`) at that dep:

- `file_filter` at `<dep>/priv/localisation/<lang>/LC_MESSAGES/<domain>.po`, so `tx pull` writes its translations into the dep's own repo
- `source_file` at `priv/localisation/<domain>.pot`, where `mix bonfire.localise.sync` gathers the sources, so `tx push` sends them

App domains (eg. `bonfire`, `errors`) keep their `file_filter` in the app, and get only their `source_file` pointed at `priv/localisation/<domain>.pot`, the copy the sync makes of their committed `.po`, which CI annotates. Domains with no path dep in this flavour are left as they are.

Only those lines change: a section is never added, removed or renamed, as Transifex identifies a resource by its section header, so another header would be a duplicate resource there.

Run by `just localise-tx-setup`, after an extension is added.

# `rewrite`

The config text with the `file_filter` and `source_file` of each section whose domain is in `owners` (and not in `app_domains`) pointed at its owner's dir, relative to the app, and the `source_file` of each app domain pointed at its `.pot`. Every other line is kept as it is.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
