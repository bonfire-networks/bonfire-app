# `ActivityPub.JsonLd.IriTerms`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/json_ld/iri_terms.ex#L2)

Which terms a JSON-LD `@context` defines as holding IRIs: the ones whose definition is a map with `"@type": "@id"`. A property with such a term holds an object or a reference to one (ActivityStreams Core §5.1), and a plain string value of it is an IRI.

This reads term definitions and nothing else: no expansion, no compaction, no IRI resolution, no loading. A context is a map, a list of maps and URLs, or a URL; a URL is not looked at here (see `ActivityPub.JsonLd.Contexts` and `ActivityPub.Federator.NestedObjects.Terms`). What it does not handle is `@import`, scoped contexts and `@vocab`, which fediverse documents rarely use; a term they would define is simply not found.

# `of`

```elixir
@spec of(term()) :: MapSet.t(String.t())
```

The IRI-typed terms the maps of `context` define, as a `MapSet`.

# `of_document`

```elixir
@spec of_document(term()) :: MapSet.t(String.t())
```

Like `of/1`, for a whole context document (the value under its `@context` key).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
