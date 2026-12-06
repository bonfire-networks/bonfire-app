# `Bonfire.Boundaries.Dimensions`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/dimensions.ex#L1)

Applies a dimension slug (the options of `:preset_dimensions`, eg. the membership slugs `open`, `local:members`, `on_request` and `invite_only`) to any object, not only a group: a group, an event, a post.

A slug is a named bundle of preset ACLs (`:preset_acls`). Applying one means taking off the ACLs of the slug the object has now and attaching those of the new one, so nothing of the old choice is left behind. A slug that grants nothing globally (`invite_only`) still takes the old one off.

What belongs to one kind of object stays with it: a group's members circle, its caretaker and its other two dimensions are the callers' business (`Bonfire.Classify.Boundaries`). This module only deals in slugs and the ACLs they stand for.

Every write takes the options of `Bonfire.Boundaries.Controlleds`: `current_user:` (who must be able to configure the object), or `skip_boundary_check: true` for system paths such as incoming federation.

# `add_slugs`

Attaches to an object the ACLs the given slugs stand for. Returns `:ok`, or the refusal.

# `apply_membership`

Sets the membership of an object: validates the slug against the membership dimension, takes off the ACLs of the membership the object has now, and attaches those of `slug`.

Options: those of `Bonfire.Boundaries.Controlleds.add_acls/3` (`current_user:` or `skip_boundary_check: true`), and `replace: false` to skip taking off the current membership, for an object that has just been made and has none (the ACLs it was made with can overlap a membership's, eg. a public post's `everyone_may_request`).

Returns `:ok`, or `{:error, reason}` and then the object keeps what it had if the slug was refused.

# `grant_to_audience`

Grants a verb to the audience of an object: the people and circles its own ACL addresses (the ones picked as recipients, and those mentioned, whom the boundary lets read it).

E.g. `invite_only` grants `:join` to nobody, so an object that only those invited may join needs this on top of it. A custom or mentions boundary gives its recipients the participation verbs, which leave the verb out, so it is added per subject to the same per-object ACL. An object with no such ACL has no audience, and nothing is granted. Call it after the recipients are known: someone addressed later is not covered.

Takes the options of `Bonfire.Boundaries.Grants.grant/5` (`current_user:`, who must be the ACL's caretaker, or `skip_boundary_check: true`). Returns `:ok`, or the first refusal.

# `remove_slugs`

Takes off an object the ACLs the given slugs stand for (`nil`s and slugs with no ACL are ignored). Returns `:ok`, or the refusal.

# `validate_slugs`

Whether each slug is one its dimension offers, for a keyword list of `dimension: slug`. Returns `:ok` or `{:error, reason}` for the first that is not.

`boundaries_normalise_direct/1` reads anything it does not recognise as an ACL id, so a slug the dimension does not offer would silently become no boundary at all: every write of a dimension goes through this check.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
