# `ActivityPub.Federator.NestedObjects.Terms`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/nested_objects/terms.ex#L2)

Which fields of a document hold objects that `ActivityPub.Federator.NestedObjects` stores as objects of their own.

A string value carries no marker; the document's `@context` says which terms have IRI values (`"@type": "@id"`, ActivityStreams Core §5.1), so the fields are read from there. No JSON-LD expansion is involved, only the term definitions (`ActivityPub.JsonLd.IriTerms`).

The set is a union with one subtraction:

  * the IRI-typed terms of the contexts the document names that are bundled (`ActivityPub.JsonLd.Contexts`, read once at compile time)
  * the terms the document's own inline context defines
  * the terms of any other context it names, fetched once and cached, a few at most per document, since the sender chooses the URLs. A context that cannot be fetched adds nothing and is not asked for again for an hour
  * the terms added in config (`include_fields`)
  * minus the fields that are never ingested, also in config (`exclude_fields`): those that name somebody or something else (`actor`, `attributedTo`, `inReplyTo`, `to`...) and the structure of collections and endpoints

Config, under the `:activity_pub` app, with the same names as the options of `fields/3`, whose lists are added to these and win over them:

    config :activity_pub, :nested_objects,
      default_policy: :authenticate_or_store,
      include_fields: [],
      exclude_fields: [...],
      max_remote_contexts: 5

# `fields`

```elixir
@spec fields(map(), term(), keyword()) :: MapSet.t(String.t())
```

The fields of a document that hold objects to ingest, as a `MapSet`.

An object nested in an activity usually has no `@context` of its own, the activity's applies, so that can be passed as the second argument. Both are read when both are there.

Options, for one call, with the same names as the config keys, added to those and winning over them: `:include_fields`, fields to ingest even if no context defines them or `exclude_fields` names them, and `:exclude_fields`, fields to leave alone.

# `policies`

```elixir
@spec policies(map(), term(), keyword()) :: %{required(String.t()) =&gt; atom()}
```

The fields of a document that hold objects to ingest, as `fields/3` finds them, each with what is done with a nested object in it that nobody vouched for (see `@policies`).

`include_fields`, in config and in the options, says it per field: a plain name keeps the policy the field already has, or gets the default (`default_policy` in config, `:authenticate_or_store` when unset); a `{name, policy}` pair (or a map of them) sets it. A call's entries win over the config's, and `exclude_fields` leaves a field out whatever its policy.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
