# `Bonfire.Boundaries.Controlleds`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/controlleds.ex#L1)

An object is linked to one or more `Acl`s by the `Controlled` multimixin, which pairs an object ID with an ACL ID.
Because it is a multimixin, a given object can have multiple ACLs applied. In the case of overlap, permissions are combined with `false` being prioritised.

The `Controlled` multimixin link an object to one or more ACLs. This allows for applying multiple boundaries to the same object. In case of overlapping permissions, the system combines them following the logic described in `Bonfire.Boundaries`.

The corresponding Ecto schema is `Bonfire.Data.AccessControl.Controlled` which is defined in a [seperate repo](https://github.com/bonfire-networks/bonfire_data_access_control).

# `add_acls`

Adds the given ACL to an object. Requires `current_user:` (who must be able to configure the object, and may only attach their own ACLs or built-in ones) or `skip_boundary_check: true` for system paths, and returns `{:error, :not_permitted}` otherwise.

## Examples

    iex> add_acls(object, :acl, current_user: user)
    {:ok, %Controlled{}}

# `changeset`

Returns a changeset for a `Controlled` with the given attributes.

## Examples

    iex> changeset(%Controlled{}, %{field: value})
    %Ecto.Changeset{}

# `create`

Creates a `Controlled` record with the given attributes.

## Examples

    iex> create(%{field: value})
    {:ok, %Controlled{}}

# `do_add_acls`

Adds the given ACL to an object with no check, for internal use: please call `add_acls/3` which checks for permission.

# `do_remove_acls`

Removes the given ACLs from an object with no check, for internal use: please call `remove_acls/3` which checks for permission.

# `get_preset_on_object`

Gets a preset ACL applied to an object, if any.

## Examples

    iex> get_preset_on_object(object)
    %ACL{}

# `grant_role`

Grants a role to a subject for an object.

## Examples

    iex> grant_role(subject_id, object, :editor)
    {:ok, %Grant{}}

# `grant_verbs`

Allows a subject some verbs on an object, where no role fits, eg. what an invitation to a group or event lets someone do.

Granted on the object's own (custom) ACL, created if it has none, so `opts` need `current_user:` (who may configure the object) or `skip_boundary_check: true`, else `{:error, :not_permitted}`. `remove_verbs/4` takes them back.

# `has_any_acl?`

Whether any of these ACLs is applied to the object, asked of the DB as a true/false rather than loading its ACLs to look.

# `list_acl_ids_on_objects`

Lists ACL IDs for several controlled objects in one query.

Returns `%{object_id => MapSet.t(acl_id)}` so callers can derive list-facing
policy metadata without loading every ACL association per object.

# `list_acls_on_object`

Lists ACLs applied to an object.
Only call this as an admin or curator of the object.

## Examples

    iex> list_acls_on_object(object)
    [%Acl{}]

# `list_all_acls_on_object`

Loads every ACL applied to an object, with its grants, in one query. Unlike `list_on_object/2` and `list_q/1`, nothing is excluded, so denial-only ACLs such as ghosting and silencing are included (eg. when deriving a reply's boundary from its parent).

# `list_grants_by_verbs`

Lists grants of a given verb on specified object(s).

## Examples

    iex> list_grants_by_verbs(objects, :read)

    iex> list_grants_by_verbs(objects, :edit, false)

# `list_objects_with_followers_grants`

Checks which objects have grants to the followers stereotype circle.

Used to distinguish Mastodon "private" (followers + mentions) from "direct" (mentions only)
when an object has no preset ACLs.

Returns a `MapSet` of object IDs that have at least one grant targeting the followers circle.

# `list_on_object`

Lists ALL boundaries (ACLs and grants) applied to an object.
Only call this as an admin or curator of the object.

## Examples

    iex> list_on_object(object)
    [%Boundary{}]

# `list_on_objects_by_subject`

Lists ACLs applied to the given objects by the subject (current_user).

## Examples

    iex> list_on_objects_by_subject(objects, current_user)
    %{object1_id => [%Acl{}], object2_id => [%Acl{}]}

# `list_preset_acl_ids_on_object`

Returns the set of ACL IDs for a single object, for visibility detection.

# `list_preset_acl_ids_on_objects`

Lists all preset ACL IDs applied to each object, for visibility detection.

Unlike `list_presets_on_objects/1` which returns one "best" ACL per object,
this returns the full set of ACL IDs, enabling set-based visibility matching
(e.g., distinguishing "public" from "unlisted" by checking for remote interaction ACLs).

Returns `%{object_id => MapSet.t(acl_id)}`.

# `list_presets_on_objects`

Lists presets ACLs applied to the given objects.

## Examples

    iex> list_presets_on_objects(objects)
    %{object_id => %Preset{}}

# `list_q`

# `list_subjects_by_verb`

Lists subjects who have been granted a given verb on specified object(s).

## Examples

    iex> list_subjects_by_verb(objects, :read)

    iex> list_subjects_by_verb(objects, :edit, false)

# `may_configure?`

Whether the user may change the boundaries of the object: they created it, are its caretaker, or are permitted to `:configure` it. An object the admin circle takes care of (eg. an instance-wide circle) may be changed by whoever may `:assign` on the instance, as `Circles.get_for_caretaker/3` lets them open it.

# `object_has_followers_grant?`

Checks if a single object has a grant to the followers stereotype circle.

# `regrant_role`

Grants a role to a subject for an object, first clearing the roles in `revoke_previous_roles`.

A role only GRANTS verbs, and writes negatives solely for explicit "cannot" roles, so granting a narrower role on top of a wider one leaves the wider one's verbs in place. Callers that mean "this role, and only this role" need the clearing, and doing it here keeps both halves on a single ACL resolution.

`revoke_previous_roles` should name only the roles the caller itself may set, never every role the subject holds: something granted for an unrelated reason must survive.

## Examples

    iex> regrant_role(subject_id, object, :contribute, [:interact, :contribute])
    {:ok, %Grant{}}

# `remove_acls`

Removes the given ACLs from an object. Requires `current_user:` (who must be able to configure the object) or `skip_boundary_check: true` for system paths, and returns `{:error, :not_permitted}` otherwise.

The ACLs a lock or a hide attaches (`:locked`, `:hidden`, and each person's own hide) are refused whoever asks, since someone else applied them and they restrict everyone but the creator: they only come off through `Bonfire.Boundaries.Blocks.unblock/3`, which applies the standing each one needs.

## Examples

    iex> remove_acls(object, acls, current_user: user)

# `remove_all_acls`

# `remove_audience_acls`

Takes away whoever an object's current audience lets in, before giving it another: the visibility ACLs of any preset, the "people I follow" ACL, and custom boundaries. Read from the object rather than from the preset the caller believes it has, since personal and custom ACLs match no preset.

Keeps what doesn't come from the chosen audience: the author's own access, blocks, locks and hides, a group's ACLs, joining an event, people added individually, and denial-only ACLs (a reply shares its parent's, so dropping one could readmit someone).

# `remove_role`

Removes a role a subject was granted on an object, undoing `grant_role/4`.

Unlike granting, this never creates the object's custom ACL: with no custom ACL there is no bespoke grant to take back.

## Examples

    iex> remove_role(subject_id, object, :editor)
    [ok: %Grant{}]

# `remove_verbs`

Takes back verbs that `grant_verbs/4` allowed a subject on an object. What denies them stays, and so does what a circle they are in allows. Needs the same `opts`, and never creates the object's custom ACL.

# `subject_has_verb_on_object?`

Returns true if the given subject has a per-object grant with the given verb on the object.
Only checks non-preset (per-object) ACLs.

# `visibility_for`

Mastodon's visibility word for one object's preset ACL ids: public when it grants the remote public ACL, unlisted for the public, unlisted or local presets, else private or direct by the followers grant (`visibility_test` pins it).

# `visibility_on_objects`

Mastodon's visibility word for each object (public, unlisted, private, direct), from its preset ACLs and followers grant: two queries for the lot.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
