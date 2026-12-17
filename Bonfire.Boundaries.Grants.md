# `Bonfire.Boundaries.Grants`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/grants.ex#L1)

A grant defines a permission (`value` boolean on a `Verb`) for a subject, within the context of an `Acl`. It defines the access rights for a specific user or circle in relation to a particular action.

A permission is a decision about whether the action may be performed or not. There are 3 possible values:

* `true`: yes, the action is allowed
* `false`: no, the action is explicitly denied (i.e. never permit)
* `null`/`nil`: unknown, the action isn't explicitly allowed (defaults to not allowed) 

The corresponding Ecto schema is `Bonfire.Data.AccessControl.Grant` which is defined in a [seperate repo](https://github.com/bonfire-networks/bonfire_data_access_control).

# `change_role`

Edit grants of an ACL based on a role.

## Examples

    iex> Bonfire.Boundaries.Grants.change_role("subject_123", "acl_456", :admin, [])
    {:ok, %Grant{}}

# `create`

Creates a new grant with the given attributes and options.

## Examples

    iex> Bonfire.Boundaries.Grants.create(%{subject_id: "123", acl_id: "456", verb_id: "789", value: true}, [])
    {:ok, %Grant{}}

# `do_grant_role`

Grants a role with no check, for internal use: please call `grant_role/4` which checks for permission.

# `do_remove_role`

Removes a role's grants with no check, for internal use: please call `remove_role/4` which checks for permission.

# `do_remove_subject_from_acl`

Removes a subject's grants from ACLs with no check, for internal use: please call `remove_subject_from_acl/3` which checks for permission.

# `get`

Gets the grant configuration by a given slug.

## Examples

    iex> Bonfire.Boundaries.Grants.get(:everyone_may_see_read)

# `grant`

Adds or update a grant on an Acl.

Takes five parameters:
- `subject_id`: who we are granting access to
- `acl_id`: what ACL we're applying a grant to
- `verb`: which verb/action
- `value`: true, false, or nil
- `opts`: additional options, which must include `current_user:` (the ACL's caretaker, or an instance admin) or `skip_boundary_check: true` for system paths, or the grant is refused with `{:error, :not_permitted}`

## Examples

    iex> Bonfire.Boundaries.Grants.grant("subject_123", "acl_456", :read, true, current_user: user)

# `grant_role`

Adds grants to an ACL based on a role.

## Examples

    iex> Bonfire.Boundaries.Grants.grant_role("subject_123", "acl_456", :admin, [])
    {:ok, %Grant{}}

# `grants`

Gets the configuration for grants.

## Examples

    iex> Bonfire.Boundaries.Grants.grants()
    %{}

# `grants_to_tuples`

Converts a list of grants to a list of tuples for a given creator.

## Examples

    iex> Bonfire.Boundaries.Grants.grants_to_tuples(%User{}, %{grants: [%Grant{}]})
    [{%User{}, :some_role}]

# `list`

Lists the grants permitted to see.

# `list_for_acl`

  Lists the grants for a given ACL.

# `list_q`

# `remove_allowed`

Removes what an ACL allows the subjects to do with the verbs, leaving what it denies them, so it never widens access.

Requires `current_user:` (who may change the ACL) or `skip_boundary_check: true` for system paths, and returns `{:error, :not_permitted}` otherwise.

# `remove_role`

Adds grants to an ACL based on a role.

## Examples

    iex> Bonfire.Boundaries.Grants.remove_role("subject_123", "acl_456", :admin, [])
    {:ok, %Grant{}}

# `remove_subject_from_acl`

Removes a subject's grants from an ACL or ACLs.

## Examples

    iex> Bonfire.Boundaries.Grants.remove_subject_from_acl("subject_123", ["acl_456", "acl_789"], current_user: user)
    {:ok, %{}}

Requires `current_user:` (who may change each ACL) or `skip_boundary_check: true` for system paths, and returns `{:error, :not_permitted}` otherwise.

# `subject_grants`

  Returns a list of grants-per-subject from a list of grants.

# `subject_verb_grants`

Returns a list of grants-per-verb-per-subject from a list of grants.

## Examples

    iex> Bonfire.Boundaries.Grants.subject_verb_grants([%Grant{}])
    %{}

# `subjects`

  Returns the subject(s) from a list of grants.

# `uniq_grants_to_create`

# `upsert_or_delete`

Inserts, updates, or deletes a grant based on the given attributes and options.

## Examples

    iex> Bonfire.Boundaries.Grants.upsert_or_delete(%{acl_id: "456", subject_id: "123", verb_id: "789", value: true}, [])
    {:ok, %Grant{}}

    iex> Bonfire.Boundaries.Grants.upsert_or_delete(%{acl_id: "456", subject_id: "123", verb_id: "789", value: nil}, [])
    {:ok, 1}

# `verb_subject_grant`

Returns a list of grants-per-subject-per-verb from a list of grants.

## Examples

    iex> Bonfire.Boundaries.Grants.verb_subject_grant([%Grant{}])
    %{}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
