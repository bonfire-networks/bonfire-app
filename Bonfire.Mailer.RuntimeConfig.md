# `Bonfire.Mailer.RuntimeConfig`
[🔗](https://github.com/bonfire-networks/bonfire_mailer/blob/main/lib/runtime_config.ex#L1)

# `config`

# `config_module`

# `mail_blackhole`

# `mailer`

# `swoosh_service`

# `tls_versions_option`

The `:ssl` option for the TLS versions in `MAIL_TLS_VERSIONS` (separated by commas), for a mail server that doesn't work with the default ones (1.2 and 1.3). None when it isn't set, or names no known version, which leaves the default ones.

## Examples

    iex> tls_versions_option(nil)
    []

    iex> tls_versions_option("1.0, 1.1,1.2")
    [versions: [:tlsv1, :"tlsv1.1", :"tlsv1.2"]]

    iex> tls_versions_option("")
    []

---

*Consult [api-reference.md](api-reference.md) for complete listing*
