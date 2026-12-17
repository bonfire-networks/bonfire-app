# `Bonfire.Boundaries.Acls`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/acls.ex#L1)

Provides functionality for managing Access Control Lists (ACLs) in the Bonfire system.

An `Acl` is a list of `Grant`s used to define access permissions for objects. It represents fully populated access control rules that can be reused. It can be used to secure multiple objects and exists independently of any object.

> ACLs (also referred to as "preset boundaries") enable you to make a list of circles and users and then grant specific roles or permissions to each of those. For example, you might create a "Fitness" ACL and grant the "Participate" role to your gym buddies, allowing them to interact with your fitness-related content, while granting the "Interact" role to your family and friends, who can view and react to your posts but not comment on them.

The corresponding Ecto schema is `Bonfire.Data.AccessControl.Acl` which is defined in a [seperate repo](https://github.com/bonfire-networks/bonfire_data_access_control).

# `acl_grants_to_tuples`

# `acl_id`

# `acl_to_grant_on`

The ACL an editor writes a grant to: the one it is editing, or else `object`'s custom ACL, created now if it has none. So opening an editor on an object writes nothing until a grant is actually changed.

# `acls`

  Returns a list of special built-in ACLs (e.g., guest, local, activity_pub).

# `acls_from_preset`

# `base_acls_from_preset`

# `built_in_ids`

Returns a list of built-in ACL IDs.

## Examples

    iex> Bonfire.Boundaries.Acls.built_in_ids()
    ["BUILT_IN_ACL_ID1", "BUILT_IN_ACL_ID2"]

# `cast`

Casts ACLs (existing ones or creating some on-the-fly) and Controlled on an object.

## Examples

    iex> Bonfire.Boundaries.Acls.cast(changeset, creator, [boundary: "local"])

# `changeset`

# `check_edit`

Like `may_edit?/2`, but returns `:ok` or `{:error, :not_permitted}`.

# `create`

Creates a new ACL.

## Examples

    iex> Bonfire.Boundaries.Acls.create(%{named: %{name: "New ACL"}}, current_user: user)
    {:ok, %Acl{}}

# `default_boundary_preset`

The boundary preset to apply when the caller didn't choose one: the restrictive `"private"` preset
(`[]` base grants — only the explicit `to_circles` recipients get access) when circles/users are
being addressed, otherwise the configured `:default_boundary_preset` (usually `"public"`). Shared
by `prepare_cast/3` and `Bonfire.Social.Objects.set_boundaries/4` so the fallback lives in one place.

# `default_exclude_ids`

Returns a list of default IDs to exclude from queries.

## Examples

    iex> Bonfire.Boundaries.Acls.default_exclude_ids()
    ["2HEYS11ENCEDMES0CAN0TSEEME", "7HECVST0MAC1F0RAN0BJECTETC", "71MAYADM1N1STERMY0WNSTVFFS", "0H0STEDCANTSEE0RD0ANYTH1NG", "1S11ENCEDTHEMS0CAN0TP1NGME"]

# `delete`

Fully delete the ACL, including permissions/grants and controlled information. This will affect all objects previously shared with this ACL.

# `edit`

Edits an existing ACL.

## Examples

    iex> Bonfire.Boundaries.Acls.edit(acl_id, user, %{name: "Updated ACL"})

    iex> Bonfire.Boundaries.Acls.edit(%Acl{}, user, %{name: "Updated ACL"})

# `exclude_stereotypes`

Returns a list of stereotype IDs to exclude from queries.

## Examples

    iex> Bonfire.Boundaries.Acls.exclude_stereotypes()
    ["2HEYS11ENCEDMES0CAN0TSEEME", "7HECVST0MAC1F0RAN0BJECTETC"]

    iex> Bonfire.Boundaries.Acls.exclude_stereotypes(false)
    ["2HEYS11ENCEDMES0CAN0TSEEME"]

# `get`

Retrieves an ACL by its slug.

## Examples

    iex> Bonfire.Boundaries.Acls.get(:instance_care)

    iex> Bonfire.Boundaries.Acls.get(:non_existent)
    nil

# `get!`

Retrieves an ACL by its slug, raising an error if not found.

# `get_for_caretaker`

Retrieves an ACL for a caretaker.

## Examples

    iex> Bonfire.Boundaries.Acls.get_for_caretaker("ACL_ID", user)
    {:ok, %Acl{}}

# `get_for_caretaker_q`

# `get_id`

Retrieves an ACL ID by its slug.

## Examples

    iex> Bonfire.Boundaries.Acls.get_id(:instance_care)
    "01SETT1NGSF0R10CA11NSTANCE"

    iex> Bonfire.Boundaries.Acls.get_id(:non_existent)
    nil

# `get_id!`

# `get_object_custom_acl`

# `get_or_create_object_custom_acl`

The object's own (custom) ACL, created now if it has none, with the acting user as its caretaker. Requires `current_user:` (who must be able to configure the object) or `skip_boundary_check: true` for system paths, and returns `{:error, :not_permitted}` otherwise. A user struct in place of the options stands for `current_user:`.

# `grant_tuples_from_preset`

# `inherit_reply_options`

Reply options inheriting the immediate parent's audience by attaching its ACLs (so later changes to them apply to the reply too), plus `retained_acl_ids`. Denial-only ACLs such as ghosting are left out of that clone, so they are shared explicitly.

# `is_built_in?`

Checks if an ACL is built-in.

## Examples

    iex> Bonfire.Boundaries.Acls.is_built_in?("BUILT_IN_ACL_ID")
    true

    iex> Bonfire.Boundaries.Acls.is_built_in?("CUSTOM_ACL_ID")
    false

# `is_object_custom?`

Checks if an ACL is a custom ACL for an object.

## Examples

    iex> Bonfire.Boundaries.Acls.is_object_custom?(%Acl{stereotyped: %{stereotype_id: "CUSTOM_ACL_ID"}})
    true

    iex> Bonfire.Boundaries.Acls.is_object_custom?(%Acl{})
    false

# `is_stereotype?`

# `is_stereotyped?`

Checks if an ACL is stereotyped.

## Examples

    iex> Bonfire.Boundaries.Acls.is_stereotyped?(%Acl{stereotyped: %{stereotype_id: "STEREOTYPE_ID"}})
    true

    iex> Bonfire.Boundaries.Acls.is_stereotyped?("STEREOTYPE_ID")
    true

    iex> Bonfire.Boundaries.Acls.is_stereotyped?(%Acl{})
    false

# `list`

Lists ACLs the current user is permitted to see.

## Examples

    iex> Bonfire.Boundaries.Acls.list(current_user: user)
    [%Acl{}, %Acl{}]

# `list_built_ins`

Lists built-in ACLs.

## Examples

    iex> Bonfire.Boundaries.Acls.list_built_ins()
    [%Acl{}, %Acl{}]

# `list_my`

Lists ACLs for a specific user.

Includes the ACLs we are the registered caretakers of that we are
permitted to see. If any are created without permitting the
user to see them, they will not be shown.

## Examples

    iex> Bonfire.Boundaries.Acls.list_my(user)
    [%Acl{}, %Acl{}]

# `list_my_q`

query for `list_my`

# `list_my_with_counts`

Lists ACLs for a specific user with grant counts (how many rules ).

## Examples

    iex> Bonfire.Boundaries.Acls.list_my_with_counts(user)
    [%{acl: %Acl{}, grants_count: 5}, %{acl: %Acl{}, grants_count: 2}]

# `list_object_custom_acls`

All of `object`'s own (custom) ACLs. There should be one at most, but some objects were left with two, so what takes access away has to cover them all.

# `list_q`

# `may_attach?`

Whether the caller may attach the ACL to an object they configure: one of their own, a built-in one (such as a preset meant to be attached), or anything for an instance admin. Never another user's custom ACL.

# `may_edit?`

Whether the caller (`current_user:`, or `skip_boundary_check: true` for system paths) may change the ACL or its grants. Only its caretaker, an instance admin, or (for an object's own custom ACL) someone who may configure that object. A built-in ACL is only for instance admins.

# `maybe_by_ids`

# `maybe_search`

# `narrow_reply_options`

Reply options private to the parent's author, the replier and `retained_acl_ids`. The parent's other ACLs are not attached, so their denials are copied, otherwise removing their positive grants could expose excluded readers. Callers must validate the narrower audience against the parent and its publication context.

# `object_custom_acl_grants?`

Whether `object`'s own (custom) ACL grants `verb` with `value` (`true` for a grant, `false` for a denial) to any of `subject_ids`.

## Examples

    iex> Bonfire.Boundaries.Acls.object_custom_acl_grants?(post, [circle_id], :reply, false)
    false

# `object_custom_acl_grants_q`

# `object_custom_acl_q`

Query for `object`'s own (custom) ACL, as `:acl`, for callers to narrow further.

# `opts_for_dropdown`

Returns options to use when querying for ACLs to show in a dropdown in the UI.

## Examples

    iex> Bonfire.Boundaries.Acls.opts_for_dropdown()
    [exclude_ids: [...], extra_ids_to_include: [...]]

# `opts_for_list`

Returns options to use when querying for ACLs to show in a list.

## Examples

    iex> Bonfire.Boundaries.Acls.opts_for_list()
    [exclude_ids: [...]]

# `prepare_cast`

# `preset_acl_ids`

# `preset_acl_ids`

Returns a list of ACL IDs for a preset (eg. "local" and "public").

# `preview`

Previews ACLs as they would be set based on provided opts.

## Examples

    iex> Bonfire.Boundaries.Acls.preview(creator, [
      preview_for_id: object_id,
      boundary: "mentions",
      to_circles: mentioned_users_or_custom_circles
    ])

    iex> Bonfire.Boundaries.Acls.preview(creator, [
      preview_for_id: object_id,
      boundary: "clone_context",
      context_id: context_object_id
    ])

# `remote_public_acl_ids`

Returns a list of ACL IDs for remote public access.

Derived from the ACL names rather than written out, because a versioned ACL keeps its name and takes a NEW id, and a literal would keep pointing at the deprecated one. The deprecated names are included so objects created before the split still match.

## Examples

    iex> ids = Bonfire.Boundaries.Acls.remote_public_acl_ids()
    iex> Bonfire.Boundaries.Acls.get_id!(:remotes_may_interact) in ids
    true

# `requested_boundary`

The boundary a caller requested, resolved like `prepare_cast/3` does (`:boundary`, else `:to_boundaries`), as a single slug or tuple.

# `retain_reply_denials`

Keeps a reply's own addressed-only boundary (eg. `mentions`, or `private` with explicit recipients) and adds the parent's denials, so addressing a reply narrowly can't readmit people the parent excludes.

# `set`

Sets ACLs (existing ones or creating some on-the-fly) and Controlled on an object.

## Examples

    iex> Bonfire.Boundaries.Acls.set(%{}, creator, [boundary: "local"])
    {:ok, :granted}

# `simple_create`

Creates a simple ACL with a name.

## Examples

    iex> Bonfire.Boundaries.Acls.simple_create(user, "My ACL")
    {:ok, %Acl{}}

# `soft_delete`

Soft-delete the ACL, meaning it will not be displayed anymore, but permissions/grants and controlled information will be preserved. This will not affect objects previously shared with this ACL.

# `stereotype_ids`

Returns a list of stereotype ACL IDs.

## Examples

    iex> Bonfire.Boundaries.Acls.stereotype_ids()
    ["STEREOTYPE_ACL_ID1", "STEREOTYPE_ACL_ID2"]

# `user_default_acl`

# `user_default_acls`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
