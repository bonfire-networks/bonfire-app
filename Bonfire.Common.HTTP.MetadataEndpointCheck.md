# `Bonfire.Common.HTTP.MetadataEndpointCheck`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/http/metadata_endpoint_check.ex#L1)

Startup task (see `Bonfire.Common.StartupTasks`) that logs a warning when the cloud metadata address (169.254.169.254) accepts a connection from this server.

The in-app SSRF guard (`Bonfire.Common.HTTP.SSRF`) refuses private addresses by name resolution, which cannot stop DNS rebinding: a name that resolves to a public address when checked and to a private one when connected. Outgoing traffic to private ranges and to the metadata address should therefore also be blocked at the network level (see the deploy docs). This check only tells an admin that the block is missing, it blocks nothing.

Skipped in the test env. Configurable:

    config :bonfire_common, Bonfire.Common.HTTP.MetadataEndpointCheck,
      enabled: true,
      timeout: 1_000

# `check`

Tries to connect to the metadata address with `connector` (a function of host, port and timeout in ms, returning `:ok` when the connection was accepted), and logs a warning when it was. Returns `:reachable` or `:unreachable`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
