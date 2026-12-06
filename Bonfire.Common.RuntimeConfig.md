# `Bonfire.Common.RuntimeConfig`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/runtime_config.ex#L1)

Config and helpers for this library.

## Environment Variables

  * `ENCRYPTION_KEY` - the key that encrypts the secrets stored in the database, such as an API key a user pastes in (see `Bonfire.Common.Vault`). Any string, which is hashed into the key. When it is not set, `SECRET_KEY_BASE` is used. Set it to the current value of `SECRET_KEY_BASE` before changing `SECRET_KEY_BASE`, or the stored secrets cannot be read any more. With neither set, secrets cannot be stored.
  * `ENCRYPTION_OLD_KEYS` - the keys that `ENCRYPTION_KEY` replaced, separated by commas, so secrets written with them can still be read. New secrets are written with `ENCRYPTION_KEY`.

Either can instead be given as a file path in `<NAME>_FILE`.

# `config`

# `config_module`

# `skip_in_ci`

Tags that skip a test in CI only: `@tag Bonfire.Common.RuntimeConfig.skip_in_ci("why")`.

In CI it's ExUnit's own `skip:` tag, which still applies when the run filters by `--only` (an include filter wins over every exclude filter, so an exclude-based `:skip_ci` tag would not, see `ExUnit.Filters.eval/4`). Outside CI it's no tag at all rather than `skip: false`, since an `--exclude skip` filter matches any test that has the key, whatever its value.

# `skip_test_tags`

# `test_formatters`

# `test_formatters`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
