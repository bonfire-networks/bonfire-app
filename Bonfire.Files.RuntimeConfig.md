# `Bonfire.Files.RuntimeConfig`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/runtime_config.ex#L1)

# `config`

# `config_module`

# `media_config`

The media types and extensions each uploader accepts, given what the machine can do (see `Bonfire.Files.MediaEdit.capabilities/0`): a type whose tool is missing is left out everywhere, so the composer's picker and the API's supported types don't offer what would be refused.

Returns `%{global: [...], uploaders: %{Module => [allowed_media_types: ..., allowed_media_extensions: ...]}, dropped: %{type => capability}}`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
