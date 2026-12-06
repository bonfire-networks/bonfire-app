# `Bonfire.WordPress.XMLRPC`
[🔗](https://github.com/bonfire-networks/bonfire_wordpress/blob/main/lib/xmlrpc.ex#L1)

The XML-RPC that WordPress's "update services" send (Settings > Writing on the site): `weblogUpdates.ping(site name, home URL)` and `weblogUpdates.extendedPing(site name, home URL, changed URL, feed URL)`, and the answers they expect.

The body comes from anyone, so a document with a DTD is refused before parsing, and the parser (`Saxy`) never expands entities.

# `fault`

The answer to a body that isn't a ping it can read.

# `parse_ping`

The method and the pinging site's home URL, or `{:error, :dtd}` for a body with a DTD, or `{:error, :not_a_ping}`.

# `thanks`

The answer to a ping it took, in the `weblogUpdates` convention.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
