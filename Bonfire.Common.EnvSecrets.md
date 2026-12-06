# `Bonfire.Common.EnvSecrets`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/env_secrets.ex#L1)

Dependency-free helper to provide secrets via files instead of exposing them in the environment.

Implements the standard secrets-file convention (Docker secrets, systemd `LoadCredential=`, Kubernetes mounted secrets): for any `<NAME>_FILE` environment variable, the secret `<NAME>` is read from the file at that path. This keeps sensitive values out of the process environment, where they otherwise leak across the process tree and to other clients. See bonfire-app#1663.

This module deliberately has **no dependencies** (only the Elixir/Erlang stdlib) so it can be called in any config file.

# `env_or_file`

Reads the secret `name` from the environment, falling back to a file or a default value.

Returns `System.get_env(name)` if it is set and non-empty; otherwise, if `<name>_FILE` is set, the trimmed contents of the file at that path; otherwise `default`.

An explicitly-set (non-empty) env var always takes precedence over its `<name>_FILE`. An empty env var is treated as unset (so it falls through to the file). Missing/unreadable files are skipped (with a warning) and yield `default`.

## Examples

    iex> System.put_env("BONFIRE_TEST_SECRET", "from-env")
    iex> Bonfire.Common.EnvSecrets.env_or_file("BONFIRE_TEST_SECRET")
    "from-env"

    iex> System.delete_env("BONFIRE_TEST_SECRET")
    iex> Bonfire.Common.EnvSecrets.env_or_file("BONFIRE_TEST_SECRET", "fallback")
    "fallback"

# `env_or_file!`

Like `env_or_file/2` but raises if the secret is provided via neither the env var nor a readable `<name>_FILE`. Use in place of `System.fetch_env!/1`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
