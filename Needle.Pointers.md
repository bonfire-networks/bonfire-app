# `Needle.Pointers`
[🔗](https://github.com/bonfire-networks/needle/blob/main/lib/pointers.ex#L1)

A context for working with Needle, a sort of global foreign key scheme.

# `assert_points_to!`

Return the provided pointer when it belongs to table queryable by the given table search term.

# `cast!`

Returns a Pointer, either the one provided or a synthesised one
pointing to the provided schema object. Does not hit the database or
cause the pointer to be written to the database whatsoever.

# `get_table_id!`

# `plan`

Given a list of pointers which may or may have their pointed loaded,
return a plan for preloading, a map of module name to set of loadable IDs.

# `query_base`

Returns a basic query over non-deleted pointable objects in the system,
optionally limited to one or more types.

If the type is set to a Pointable, Virtual or Mixin schema, records
will be selected from that schema directly. It is assumed this
filters deleted records by construction: a virtual's view only lists
pointers with no `deleted_at`, and a pointable's record is deleted by
a trigger when its pointer is marked deleted (see the README's
"Pointables"), losing the record's own fields: restoring it means
inserting it again.

Otherwise, will query from Pointer, filtering not is_nil(deleted_at)

# `schema`

# `table`

Looks up the table for a given pointer

---

*Consult [api-reference.md](api-reference.md) for complete listing*
