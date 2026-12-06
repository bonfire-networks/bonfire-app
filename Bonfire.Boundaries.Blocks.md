# `Bonfire.Boundaries.Blocks`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/blocks.ex#L1)

Handles blocking of users and instances

This module provides functions to block and unblock users or instances, check
if a user or instance is blocked, and manage block lists. It also includes
federation support for ActivityPub.

# `ap_publish_activity`

Publishes a thread closing or reopening as `Lock` / `Undo{Lock}`.

Reached through the `federation_module: __MODULE__` override rather than by type dispatch, since the object being locked is a post, whose own context module would otherwise be asked to publish a verb it knows nothing about.

⚠️ The moderator's REASON has nowhere to come from yet: an incoming lock carries it in `summary` and we store it (`maybe_store_moderation_reason/2`), but a local lock creates grants rather than a record, so there is nothing to read back. Emitted without one until that is decided.

# `ap_receive_activity`

Handles incoming Block activities from ActivityPub federation.

A moderator closing a thread to further replies. Locking IS a block of type `:lock` on the object, so this needs no new concept: what arrives as `Lock` from the threadiverse is the same thing our own "lock a post" does. The reason travels in `summary`, as it does on a mod-removal `Delete`; we do not have anywhere to show it yet.

## Examples

    iex> Bonfire.Boundaries.Blocks.ap_receive_activity(blocker, activity, blocked)

# `block`

Blocks, silences, or ghosts a user or instance.

## Block a user for current user

    iex> Bonfire.Boundaries.Blocks.block(user, current_user: blocker)
    {:ok, "Blocked"}

## Block a user for everyone on the instance (as an admin/mod)

    iex> Bonfire.Boundaries.Blocks.block(user, current_user: admin, scope: :instance_wide)
    {:ok, "Blocked"}

## Silence a user for current user

    iex> Bonfire.Boundaries.Blocks.block(user, :silence, current_user: blocker)
    {:ok, "Blocked"}

## Silence a user for everyone on the instance (as an admin/mod)

    iex> Bonfire.Boundaries.Blocks.block(user, :silence, current_user: admin, scope: :instance_wide)
    {:ok, "Blocked"}

## Ghost a user for current user

    iex> Bonfire.Boundaries.Blocks.block(user, :ghost, current_user: blocker)
    {:ok, "Blocked"}

## Ghost a user for everyone on the instance (as an admin/mod)

    iex> Bonfire.Boundaries.Blocks.block(user, :ghost, current_user: admin, scope: :instance_wide)
    {:ok, "Blocked"}

## For system paths (federation, scaffolding, migrations), where nobody acts

    iex> Bonfire.Boundaries.Blocks.block(user, :ghost, scope: :instance_wide, skip_boundary_check: true)
    {:ok, "Blocked"}

# `blocked_subset_for`

Which of `subjects` (users, instance circles, or their ids) are blocked with `block_type`, answered for all of them at once, the way `is_blocked?/3` answers for one with the same `opts`: blocked instance-wide, or by any of the users in `opts` (`:user_ids`, else the current user).

Put the result in `opts[:resolved][:blocked]` and `is_blocked?/3` answers from it for those subjects, with the same block type and users, rather than querying. For anything else it still queries.

# `check_blocked!`

Throws `:blocked` if any subject in the list is blocked instance-wide for the given block type.

## Examples

    iex> Bonfire.Boundaries.Blocks.throw_blocked!([user1, user2], :ghost, :instance_wide)
    ** (throw) :blocked

    iex> Bonfire.Boundaries.Blocks.throw_blocked!([user1], :ghost, :instance_wide)
    :ok

Returns :ok if none are blocked.

# `count_blocked`

Counts subjects in instance-wide block circles.

# `federation_module`

# `instance_wide_block`

Blocks a user or instance for everyone on the instance (for admin/mod use only).

## Examples

    iex> Bonfire.Boundaries.Blocks.instance_wide_block(user, :ghost, current_user: admin)
    {:ok, "Blocked"}

# `instance_wide_circles`

# `is_blocked?`

Checks if a user or instance is blocked.

## Examples

    iex> Bonfire.Boundaries.Blocks.is_blocked?(instance, :ghost, current_user: checker)
    false

    iex> Bonfire.Boundaries.Blocks.is_blocked?(user, :silence, :instance_wide)
    true

# `list`

Lists blocked users or instances for a given block type and scope

## Examples

    iex> Bonfire.Boundaries.Blocks.list(:ghost, :instance_wide)
    [%{id: "123", type: :ghost}, %{id: "456", type: :ghost}]

    iex> Bonfire.Boundaries.Blocks.list(:silence, current_user: user)
    [%{id: "789", type: :silence}]

# `lock`

Closes an object to further participation: a moderator locking a thread, or a group being archived.

A named wrapper over `block/3`, so call sites say what they mean rather than passing a `:lock` atom, and so there is ONE seam to hang outgoing federation on when it lands — no block of any kind federates today.

## Examples

    iex> Bonfire.Boundaries.Blocks.lock(post, current_user: moderator)

# `reject_blocked`

Filters a list of subjects, returning only those not blocked instance-wide for the given block type.

## Examples

    iex> Bonfire.Boundaries.Blocks.reject_blocked([user1, user2], :ghost, :instance_wide)
    [user2]

    iex> Bonfire.Boundaries.Blocks.reject_blocked([%{id: "a"}, %{id: "b"}], :any, :instance_wide)
    [%{id: "a"}, %{id: "b"}] # if none are blocked

Returns the same type as input (structs or IDs).

# `restricted_ids`

A page of the user ids someone restricts, newest id first. `:silenced` is everyone silenced; Mastodon keeps two lists: `:block` is everyone both ghosted and silenced (a full block), `:mute` everyone silenced and not ghosted (a full block silences too); ghosted-only accounts are in neither. Users only, so a silenced group or a gone account never takes a slot on a page. Opts: `current_user:`, `limit:`, `after:` (older ids), `before:` (the closest newer ids, for Mastodon's `min_id`).

# `types_blocked`

Converts provided block types (eg. `:ghost` or `:silence`) into a list of internal block types.

## Examples

    iex> Bonfire.Boundaries.Blocks.types_blocked([:ghost, :silence])
    [:ghost_them, :silence_them]

    iex> Bonfire.Boundaries.Blocks.types_blocked(:ghost)
    [:ghost_them]

    iex> Bonfire.Boundaries.Blocks.types_blocked(nil)
    [:silence_them, :ghost_them]

# `unblock`

Unblocks a user or instance.

## Examples

    iex> Bonfire.Boundaries.Blocks.unblock(user, :ghost, current_user: unblocker)
    {:ok, "Unblocked"}

    iex> Bonfire.Boundaries.Blocks.unblock(user, :silence, current_user: admin, scope: :instance_wide)
    {:ok, "Unblocked"}

# `unblock_all`

Unblocks *all* users or instances for a given block type and scope (only used for debugging purposes)

## Examples

    iex> Bonfire.Boundaries.Blocks.unblock_all(:ghost, :instance_wide)
    {:ok, "All unblocked"}

# `unlock`

Reopens an object closed by `lock/2`. Needs the same standing as locking it, and, for a lock someone else made, the standing of a moderator: an author reopens their own lock, not a moderator's.

# `user_block_circles`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
