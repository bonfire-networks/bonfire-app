# `Bonfire.Classify`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/classify.ex#L1)

An extension for [Bonfire](https://bonfire.cafe/) that handles:

- Defining categories/topics
- Defining relationships (parent or related) between categories to create taxonomies

Use Bonfire.Tag if you want to tag/classify posts or other objects with these categories/topics.

## Handy commands

## Copyright and License

Copyright (c) 2020 Bonfire, Haha Academy, and CommonsPub Contributors

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with this program. If not, see <https://www.gnu.org/licenses/>.

# `arrange_categories_tree`

# `can_create_topic?`

Whether `user` may create a topic in `group`: the group's managers (creator, `:edit` or `:mediate`). Shared by the topic-creation handler and the UI that offers the button, so the two can't disagree.

# `ensure_update_allowed`

# `group_manager?`

Whether `user` is one of the group's own managers: its creator, or whoever holds `:edit` or `:mediate` on it (its moderators). Instance admins aren't counted here, see `ensure_update_allowed/3`.

# `instance_admin?`

Whether `user` is signed in as an instance admin, who manages the groups the instance hosts whether or not they moderate them (`ensure_update_allowed/3`).

# `instance_pinned_groups`

Instance-pinned groups in admin order (`Pins.rank_pin(_, :instance, _)`), for the admin reorder UI.

# `load_sidebar_category`

One group or topic loaded as the sidebar's tree loads its rows (see `load_categories_ordered/1`), for a row that appears while it is open. nil if there is none (or it is archived).

# `managing_as_instance_admin?`

Whether `user` manages `group` only as an instance admin: a group hosted here, which they don't manage as its creator or moderator. What the group's settings tell them.

# `my_archived_groups`

Lists the current user's archived (soft-deleted) groups they're allowed to restore.

Reuses the same follow-based source as the sidebar (follows persist past `soft_delete/2`),
keeping only soft-deleted groups the user can update.

# `my_followed_tree`

# `my_pinned_tree`

The user's pinned groups in sidebar order, with their visible direct topics as `[{group, [{topic, []}]}]`.
Pin (not follow/bookmark) drives sidebar visibility. Admin-curated instance pins come first, in
the admin-set order (`Pins.rank_pin(_, :instance, _)`), followed by the user's own pins.

# `publish`

# `publish_existing_in`

Publishes an object that already exists in the first of `groups` the creator may tag, for objects that arrive without running an epic (so without the Tag act): that group becomes its tree parent and its `Bonfire.Classify.Boundaries.acl_ids_for_published_in/1` ACLs are attached, the same two things the Tag act and `SetBoundaries` do for an object being created.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
