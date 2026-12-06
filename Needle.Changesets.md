# `Needle.Changesets`
[🔗](https://github.com/bonfire-networks/needle/blob/main/lib/changesets.ex#L1)

# `build_assoc`

Like Ecto.build_assoc/3, but can work with a Changeset

# `built?`

True if the schema object's current state is `:built`

# `cast`

Like `Ecto.Changeset.cast` but for Pointables, Virtuals and Mixins.

If a pointable or virtual, Generates an ID if one is not present.

# `cast_assoc`

# `cast_belongs_to`

# `cast_has_many`

# `cast_has_one`

# `config_for`

# `deleted?`

True if the schema object's current state is `:deleted`

# `get_field`

# `insert_verb`

# `loaded?`

True if the schema object's current state is `:loaded`

# `merge_child_errors`

# `put_assoc`

Like `put_assoc!/3` but doesn't raise if the association doesn't exist

# `put_assoc!`

Like `Ecto.Changeset.put_assoc/3` but for Pointables, Virtuals and Mixins.

Copies across keys where possible.

# `put_id_on_mixins`

# `put_new_id`

# `state`

Returns the schema object's current state.

# `update_data`

# `valid?`

true if the provided changeset or list of changesets is valid.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
