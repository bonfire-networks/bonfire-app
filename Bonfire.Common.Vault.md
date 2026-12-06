# `Bonfire.Common.Vault`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/vault.ex#L1)

The vault that encrypts secrets stored in the database, such as an API key a user pastes in (see `Bonfire.Common.Encrypted.Binary`, the field type that uses it). It is started with the app.

The key comes from the `ENCRYPTION_KEY` environment variable (or the file named by `ENCRYPTION_KEY_FILE`), and when that is not set, from `SECRET_KEY_BASE`. Either way the key is the SHA-256 of the string, so the same string gives the same key from both variables: to stop depending on `SECRET_KEY_BASE` (e.g. if rotating it), copy its current value into `ENCRYPTION_KEY`, and the stored secrets stay readable after `SECRET_KEY_BASE` changes.

To change the key, put the new one in `ENCRYPTION_KEY` and the old one in `ENCRYPTION_OLD_KEYS` (several, separated by commas). A stored secret says which key it was written with, so the old keys only read, and new secrets are written with the new key.

With neither `ENCRYPTION_KEY` nor `SECRET_KEY_BASE` set the vault has no key: it starts, but refuses to encrypt, so nothing secret is stored in plain text.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `ciphers`

```elixir
@spec ciphers() :: keyword()
```

The ciphers the environment gives, as Cloak takes them: the first one writes, and all of them read. Empty when there is no key.

# `start_link`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
