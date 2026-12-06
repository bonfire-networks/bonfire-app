# `ActivityPub.JsonLd.Contexts`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/json_ld/contexts.ex#L2)

The JSON-LD contexts bundled in `priv/json_ld_contexts`, read and decoded once at compile time. Everything that needs a well-known context goes through here, so there is one list of them and no file is read at runtime: the loader for LD signatures, and the set of terms that hold objects (`ActivityPub.Federator.NestedObjects.Terms`).

To bundle another context, put its file in the directory and add its URL below.

# `bundled?`

Whether this URL is a bundled context.

# `get`

The decoded document of a bundled context, `nil` for any other URL.

# `iri_terms`

The IRI-typed terms of a bundled context, `nil` for any other URL.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
