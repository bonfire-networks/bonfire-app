# `ActivityPub.Queries.Fragments`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/queries_fragments.ex#L2)

Expressions on an `ap_object` row's `data`, one place each, for use inside a query: `import ActivityPub.Queries.Fragments`, with `Ecto.Query` imported. Apart from `ActivityPub.Queries`, as a macro cannot be used in the module that defines it.

# `context_of`
*macro* 

The thread a row is in, its `context`, given the row's binding: from `data`, else from `data_received`, as a signed row's `data` holds only what normalisation changed. Not indexed.

# `object_id_of`
*macro* 

The id of the object an activity is about, embedded (`object.id`) or named (`object`). The expression the `ap_object` index on it is built on, so a query filtering on this uses the index.

# `recipients`
*macro* 

Everyone an activity is addressed to, `to`, `cc`, `bto`, `bcc` and `audience`, as one jsonb array, for one test (`?`) in place of five. A field that is a lone string, as `audience` often is, becomes one element; a missing one adds nothing.

# `target_of`
*macro* 

The `target` of the activity in a row, given the row's binding: from `data`, else from `data_received`, as for `context_of/1`. Not indexed.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
