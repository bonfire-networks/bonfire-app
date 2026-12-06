# `Bonfire.Boundaries.Scaffold.Groups`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/boundaries/scaffold_groups.ex#L1)

Creates default boundary setup for a new group (Category with type: :group).

Groups get a dedicated `members` circle (stereotyped) that is used for membership
tracking and member counts. Topics do not need this — they use follows only.

# `administer_acl`

Returns the group's own `i_may_administer` ACL, creating it and attaching it to the group if it doesn't exist.

The same stereotype every user has over their own account, granting the group `:administer` over itself, so what it does in its own name passes the same verb checks as anyone else's rather than being accepted for coming from its host.

# `block_acls`

Returns the group's own block ACLs (`ghosted_cannot_anything`, `silenced_cannot_reach_me`), creating its block circles and ACLs if it has none, attached to the group itself.

What a ban (`Bonfire.Classify.Categories.ban/4`) works through: the banned person goes in the group's `ghost_them` or `silence_them` circle, and these ACLs deny them on the group and, attached by `Bonfire.Classify.Boundaries.acl_ids_for_published_in/1`, on what is published in it. Created with the group rather than at its first ban, so posts from before a ban carry them too.

# `create_default_boundaries`

Creates the default boundaries for a newly-created group, including a stereotyped
members circle owned by the group itself as caretaker.

Structure only: the circles. Which content boundary the group's posts default to is POLICY, and belongs to the caller, because both callers know it better than a scaffold can. `Classify.Boundaries.init_boundaries/4` takes it from `resolve_dims/1`, which derives it from the visibility the group actually has when the creator named no default; `Scaffold.Groups.DataMigration` takes it from the group's existing value. A default written here would run before either and overwrite both.

## Examples

    > Bonfire.Boundaries.Scaffold.Groups.create_default_boundaries(group)

# `empower_moderators_circle`

Gives a group's moderators circle the `:moderate` role on the group ITSELF, which is what lets its moderators act on the group (eg. take a post out of it), where `moderators_acl/1` covers what is published in it.

Idempotent, so every path that fills the circle can call it: creating the group, promoting someone, and syncing a mirror's moderators from its origin. The last one used to fill the circle without it, so a remote community's moderators could lock a post in our mirror but not remove one from it. `current_user` is the group itself (or whoever is acting), as caretaker of the group's own custom ACL.

# `find_stereotype_acl`

Finds a group's stereotype ACL (eg. `:group_mods_may_moderate`) without creating it, for read paths such as rendering a composer. Returns `nil` when the group has none.

# `list_moderators`

Lists the users in a group's moderators circle, with their character loaded (a caller that reads their profile preloads it).

Read-only, unlike `moderators_circle/1` it never creates the circle (so it's safe to call on any category). Returns `[]` when there's no moderators circle.

# `members_acl`

Returns the ACL through which a members-only group's members and moderators participate in what is published in it, creating it if it doesn't exist.

Grants both circles the `:participate` role, which is what each post's own ACL granted them when a group's composer addressed them per post. One shared ACL costs each post a single `Controlled` row instead.

# `members_circle`

Returns the members circle for a group, creating it if it doesn't exist.

# `moderators_acl`

Returns the ACL through which a group's moderators moderate what is published in it, creating it if it doesn't exist.

One per group, like each user's `i_may_administer`: the group is its caretaker, and it grants the group's moderators circle the `:moderate` role. Attaching this one ACL to each object costs a single `Controlled` row, where granting on each object would create a custom ACL and grants per object, and promoting or demoting a moderator changes the circle rather than anything per object.

# `moderators_circle`

Returns the moderators circle for a group, creating it if it doesn't exist.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
