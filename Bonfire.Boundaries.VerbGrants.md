# `Bonfire.Boundaries.VerbGrants`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/verb_grants.ex#L1)

Context module for transforming verb-level permissions between internal and API formats.
Lives in bonfire_boundaries (not bonfire_ui_boundaries) so it can be called from
both UI components and the GraphQL/REST API layer.

# `reconstruct_verb_permissions`

Reconstructs verb_permissions map from to_circles and exclude_circles lists.

This is the reverse of transform_to_circles_format/1, used to restore state
when components are recreated (e.g., modal reopening).

# `split_from_circles`

Splits the per-verb entries out of a `to_circles` list, returning `{verb_grants, recipients}`.

A `to_circles` entry is either a recipient (a circle or user, optionally `{subject, role}`), or `{subject, verbs: verbs}`, which grants or denies single verbs without making the subject a recipient: `verbs` lists verbs to grant (`[:like, :reply]`) or each verb's value (`[like: false, reply: true]`). A subject may be a circle's name, as elsewhere in `to_circles`, a stereotype (eg. `:followers`) meaning `creator`'s own circle (`Bonfire.Boundaries.Circles.resolve_id/2`); an entry for a circle the creator doesn't have is dropped.

    iex> split_from_circles(["user_id", {"circle_id", verbs: [:like, quote: false]}], creator)
    {[{"circle_id", :like, true}, {"circle_id", :quote, false}], ["user_id"]}

# `transform_acl_to_verb_format`

Transforms ACL subject verb grants to verb permissions format for display.

Takes ACL grants structure:
`%{subject_id => %{subject: subject, grants: %{verb_id => grant}}}`

Returns `{verb_permissions, to_circles}`.

# `transform_to_verb_grants_format`

Transforms the internal verb permissions format to direct verb grants, bypassing the role system.

Takes a map like:
`%{"like" => %{"circle_id_1" => :can, "circle_id_2" => :cannot}, "boost" => %{"circle_id_1" => :can}}`

Returns a flat list of `{circle_id, verb_atom, boolean}` triples.

# `update_verb_permission`

Updates a single verb permission for a specific circle.

# `verbs_entry?`

Whether a `to_circles` entry grants or denies single verbs (`{subject, verbs: …}`), rather than naming a recipient.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
