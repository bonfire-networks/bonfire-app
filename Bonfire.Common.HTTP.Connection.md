# `Bonfire.Common.HTTP.Connection`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/http/connection.ex#L1)

Specifies connection options for HTTP requests

# `adapter_options`

# `default_http_ssl_options`

Returns default SSL options for low-level networking functions.

You can override any option by passing a keyword list.

## Examples

    iex> Bonfire.Common.HTTP.Connection.default_ssl_options()
    [
      verify: :verify_peer,
      cacertfile: :certifi.cacertfile(),
      verify_fun: &:ssl_verify_hostname.verify_fun/3
    ]

    iex> Bonfire.Common.HTTP.Connection.default_ssl_options(verify: :verify_none)
    [
      verify: :verify_none,
      cacertfile: :certifi.cacertfile(),
      verify_fun: &:ssl_verify_hostname.verify_fun/3
    ]

# `default_ssl_options`

Returns default SSL options for low-level networking functions.

You can override any option by passing a keyword list.

## Examples

    iex> Bonfire.Common.HTTP.Connection.default_ssl_options()
    [
      verify: :verify_peer,
      cacertfile: :certifi.cacertfile()
    ]

    iex> Bonfire.Common.HTTP.Connection.default_ssl_options(verify: :verify_none)
    [
      verify: :verify_none,
      cacertfile: :certifi.cacertfile()
    ]

# `new`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
