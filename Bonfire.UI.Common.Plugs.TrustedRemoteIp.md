# `Bonfire.UI.Common.Plugs.TrustedRemoteIp`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/trusted_remote_ip.ex#L1)

Sets the request's `remote_ip` to the client's address from the forwarding headers (`x-forwarded-for` and the like), but only when the request comes from a trusted proxy: a peer on loopback or a private network (a reverse proxy on the same host or network), or in the CIDR blocks of `config :bonfire_ui_common, :trusted_proxies` (env `TRUSTED_PROXIES`). A client connecting directly from anywhere else keeps its own address, so it cannot pick the address that rate limits and logs see by sending a header.

# `client_ip`

The client's address, by the same rule as the plug: the one in the forwarding `headers` (a list of `{name, value}`, such as a socket's `x_headers`) when the `peer` is a trusted proxy, otherwise the `peer` itself. Falls back to the `peer` when the headers carry no usable address. Both are IP tuples.

# `configured_proxies`

The CIDR blocks of the configured trusted proxies.

# `trusted_peer?`

Whether the `peer` address (an IP tuple) is in a loopback or private network, or in the configured trusted proxies.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
