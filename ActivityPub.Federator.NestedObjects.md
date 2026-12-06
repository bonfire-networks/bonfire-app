# `ActivityPub.Federator.NestedObjects`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/nested_objects/nested_objects.ex#L2)

Stores the objects nested in the fields of another object (an event's `location`, a recipe's `instrument`, a service's `generator`) as objects of their own, and leaves their AP ids in the fields, so the document stays plain ActivityPub and a reader loads each by id.

Which fields hold objects is read from the document's `@context` (`ActivityPub.Federator.NestedObjects.Terms`). For each nested object in one of them:

  * the copy at its origin is fetched, and wins over the embedded one
  * if that cannot be done, the embedded copy is stored as it came
  * what is not an object of a type we know, or has no `id` to fetch or store under, is left where it is

What a caller points at the stored objects with is its own business.

# `ingest`

Options: `:context` (the `@context` of the document the object is nested in, which applies when the object has none of its own), `:include_fields` and `:exclude_fields` (fields to ingest, or to leave alone, for this call, winning over the context and the config), `:fetch_remote?` (default `true`; with `false` nobody is asked and each embedded copy is stored as it came), `:to` (the audience a stored embedded copy is given when it has none, default the object's own), and the options of `ActivityPub.Federator.Fetcher.fetch_object_from_id/2`.

What a nested object is stored as is settled here: a copy we fetched is `:fetched`, an embedded copy is `:unverified`, whatever the options say about the document that carried it.

# `reembed`

The inverse of `ingest/2`, for a copy of somebody else's object built from the row we hold (`row`) to send on: each field `ingest/2` would have looked in that holds the id of a nested object we hold is given the object back, as its author sent it, in place. Never asks anybody: an id we do not hold stays an id, and so does one we hold only because we fetched it (the author sent an id there). A nested object that kept its original (its own proof held) is given as that original, so the proof still verifies.

The fields are those of the ActivityStreams context and the configured ones (`Terms.policies/3` given that context), as a stored row has lost its own `@context`: a term only another context defines stays an id. Our own objects are returned as they are, and so is a document that kept its own original, which a caller sends instead.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
