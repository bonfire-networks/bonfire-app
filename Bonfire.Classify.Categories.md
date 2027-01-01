# `Bonfire.Classify.Categories`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/categories.ex#L1)

# `accept_invite_link`

Lets in someone who used an invite link to the group that `inviter` made (`Bonfire.Invite.Links.use_link/2`), whether the group reviews joins or takes only invited people.

Someone here becomes a member and a follower: `{:ok, %{member: true}}`. Someone on another instance is allowed to join, and does so from their own account: `{:ok, %{invited: true}}`. `already: true` is added when there was nothing to do.

Refused if the inviter may not `:invite` to the group, if the group (or the instance) has blocked the person, as a silence doesn't deny joining, and for a group hosted elsewhere, which its own instance decides on.

# `accept_join_request`

Accept a pending join request for a group, adding the requester to its members circle.

The request is typed by the `:join` verb rather than being a follow awaiting approval. Accepting it also makes the requester a follower, since pressing Join asks for both and the group's posts are delivered to followers: their pending follow request on the group is accepted if they have one, and otherwise they are followed for. For a remote requester that follow is recorded here and not federated, since it would have to be sent as them.

Refuses any request that is not a join request, and checks the accepter may mediate the group, both before the request is consumed.

# `add_member`

Adds someone to a group's members circle directly, without their asking.

Useful until we have an invite flow. Only usable by someone who moderates both the group and the instance, and only to add someone local: someone on another instance joins with their own `Follow` or `Join`, which we can't send for them. `skip_boundary_check: true` skips the instance moderator rule, for callers that already decided (eg. a test's setup).

# `add_moderator`

Promote a user to moderator of a group (moderator/admin only).

Grants the `:moderate` role to the group's *moderators circle*, then
adds the user to that circle. Because the grant is on the circle, every member of it inherits `:mediate` automatically, so promoting is just circle membership.

Also makes them a member, because a members-private group's posts are addressed to its members circle, and a moderator who cannot read a post cannot moderate it. Membership only: they are not made to follow the group, nor is it pinned to their sidebar, since neither was asked for.

# `ap_publish_activity`

# `ap_publish_activity`

# `ap_receive_activity`

Receives a remote actor joining, following or leaving one of our groups.

A `Follow` is ambiguous and nothing in the message settles it: Lemmy means "join" by it, Mobilizon means only "subscribe" and sends `Join` for the other. `follow_and_maybe_join_group/3` implements the reading, which is to do the act that was sent and add the other half only for an actor who held neither.

`Join` means membership, and nothing is sent back as a `Follow`. The member is still made a follower HERE, unfederated, because the group's posts are delivered to its followers, whereas Mobilizon (which sends `Join` alone) delivers to its members collection. `Leave` drops membership and that follow with it, but keeps a follow they sent themselves, which is what lets someone keep reading a group after leaving it.

An `invite_only` group refuses, and we answer nothing at all: a `Reject` would be more honest but it resets the sender's button and invites the same request again, and silence is what Mobilizon does too.

## A group as the object of an activity

Receives a group that arrives as the OBJECT of an activity, e.g. a `Create{Group}`.

That is the same thing as meeting its actor, with the same fields, policy flags and moderators, so it resolves through the actor path rather than mapping AS2 a second time. Mapping it here separately is what let the two drift: this clause used to pass the raw AS2 map through as `category:` with a hardcoded boundary, so a community that arrived this way had no name, no summary and none of its declared policy.

# `ap_receive_category_tags`

The local categories that the `Category` items in an incoming object's `tag` point at (FEP-9b2b), matched by their AP id.

Only items of type `Category` are read. A `Hashtag`, a `Mention` and the like are other readers' business. An `id` that names no local category matches nothing, which includes every remote one.

An item that no local category matches, and that has a `name`, becomes a new local topic when the creator is local. A remote creator makes none here. The `id` of such an item is not kept.

## Examples

    iex> Bonfire.Classify.Categories.ap_receive_category_tags(nil, nil)
    []

    iex> Bonfire.Classify.Categories.ap_receive_category_tags([%{"type" => "Hashtag", "name" => "#jazz"}], nil)
    []

# `apply_topic_choices`

Applies a topics modal's choice: the given topic ids, but only those that are among what `topic_choices/3` offers this person for the group, so a forged id can't follow or bell an unrelated object. Repeating it changes nothing. `{:ok, ids}` of the topics acted on.

# `archived_groups`

The archived groups (and topics) among `ids` (a list, or a query selecting ids), as `get_archived/1` builds them.

# `archived_type`

An archived category's `type`, for restoring it: archiving deleted the row that held it, so it's read from what survives. A group has a members circle (a separate object it caretakes), a topic doesn't. ⚠️ A topic converted from a group keeps its circles (`convert/3`), so it reads as a group.

# `attrs_prepare_tree`

# `attrs_with_username`

# `auto_bell_new_users?`

Returns true if new users are configured to get the bell on this group (notifications for its new posts) when they sign up.

# `auto_join_new_users?`

Returns true if new users are configured to auto-join this group on registration.

# `bell_group`

Signup hook for `set_auto_bell_new_users/3`: turns on this person's bell on the group, so its new posts reach their notifications.

No boundary check, as for the auto-join hook: it acts on a new account, not on behalf of someone who must be allowed to see the group. `Bonfire.Notify` is asked rather than called, since this extension does not depend on it.

# `by_username`

# `can_add_members?`

Whether `user` may add members to `group` directly (`add_member/4`), so a UI offers it only to those it would allow: someone who moderates the group and the instance.

# `can_create_group?`

Checks whether the current user is allowed to create a group given instance settings.

# `can_remove_post_from_group?`

Whether `remove_post_from_group/3` would allow it, so a UI offers the action only to those it would: the post's author, or someone who moderates the group.

# `cancel_join_request`

Withdraw the current user's pending join request, deleting it and its notification so it can no longer be accepted. Any follow or pending follow request is left alone.

Answers `{:error, :not_found}` when nothing is pending, including a request a moderator already declined.

# `clean_username`

# `collection_items`

Items of a group's `moderators` collection, which is what `attributedTo` points at. 1b12 receivers accept moderation when the actor is mod-listed, so this is what lets our moderators act for the group from their own instances.

And of its `members` collection, paged by the `limit` and `offset` opts. Every group declares that one, so its members are only listed when the group's visibility shows them, and otherwise it's served empty.

And of its `narrower` collection: the topics and subgroups in it (SKOS's inverse of the `broader` each of them names), paged the same way, and only those the fediverse may see.

# `collection_total`

`totalItems` for a group's `moderators` or `members` collection.

# `convert`

Converts one of our categories from a topic into a group, or back, by whoever may edit its settings (`Bonfire.Classify.ensure_update_allowed/2`). A mirror of a remote one is converted by its own declarations instead (`remote_type/1`, on every fetch).

A topic becoming a group gets a group's scaffold (its members and moderators circles) and dimensions: its parent group's when it is in one, so a SUBGROUP, else the defaults. A group becoming a topic keeps its circles and boundaries, so converting back finds them. Either way its actor `Update` tells the instances that mirror it, which convert their copy too.

# `create`

Create a brand-new category object, with info stored in profile and character mixins

# `create_remote`

# `federation_module`

# `filter_named`

Filters a list of categories/topics to only those with a name.

# `first_members`

The first `limit` people (newest first) of one circle of each group, in two queries: `stereotype_by_group` maps a group id to `:group_members` or `:group_moderators`. Returns `%{group_id => [subject]}`; groups with nobody in that circle are left out. Not boundary-checked, as `list_members/2`: the caller decides who may see them (eg. `roster_visible?/2`).

# `follow_and_maybe_join_group`

Act on an incoming `Follow` of a group, whose meaning the message itself does not settle.

From Lemmy a `Follow` means "join"; from Mobilizon it means only "subscribe", and Mobilizon sends `Join` for the other. So the rule is: always do the act you were sent, and add the other half only for someone who was not already following, since a repeat `Follow` (Lemmy re-sends periodically to keep a subscription alive) is the same choice restated rather than a request for more. A `Follow` therefore ALWAYS produces a follow and SOMETIMES also membership, never a join alone, which is why the name says `maybe_join` rather than "and/or".

Only the AP ingest path needs this, since every other caller knows its own intent. It deliberately does NOT live inside `join_and_follow_group/3`, which would break the UI: a local user who already follows and then presses Join would take the "already holds one" branch and stay a non-member, having just asked to join.

`invite_only` decides only the join half, being a membership value. A `Follow` of an invite-only group whose visibility permits following is a legitimate subscription, so it is honoured without membership.

# `follow_answered`

A group hosted elsewhere answered a local person's `Follow`. Where following IS joining (Lemmy, PieFed, Mbin, NodeBB), the group never answers the `Join` sent alongside, so its answer to the `Follow` settles a pending join request too. Such a group's actor declares no `members` collection, which software that answers joins itself does (Mobilizon, Smithereen, Bonfire). Not `openness`: `Transformer.fix_openness/1` fills that in on storage for any actor stating `manuallyApprovesFollowers`. Does nothing without a pending join request, since following alone is not joining.

# `follow_eligible?`

Whether Follow is the natural action for a group with this membership, rather than Join or Request.

Anything but `"request"`: an invite-only announcement channel surfaces Follow as its primary action, and a freely-joinable group offers both.

# `follow_group`

Subscribe to a group's feed without joining it.

Its own act, which is what lets someone leave a group and keep reading it (`leave_group/3` deliberately keeps the follow). Where a caller means "join", including one acting on a remote `Follow` of a group, use `follow_and_maybe_join_group/3` instead.

This adds nothing to `Follows.follow/3` but the group-shaped answer. That function already fetches the group, gates on the `:follow` verb (falling back to a request if only `:request` is granted), and is idempotent for someone who already follows, since `do_follow/3` answers `maybe_already_followed/2` on conflict. So the guard `join_and_follow_group/3` depends on — calling this without checking must not raise a duplicate-`Follow` unique-index violation — is kept one level down, and repeating it here would only cost a second query.

The `:follow` verb has one home and the visibility dimension is what grants it, which is how a group that merely reviews ENTRY still accepts an ordinary follow.

Answers only what following decided, `following:` or `requested:`, leaving membership to whoever knows it. The coupled entry points merge the two halves.

# `followed_outbox_ids`

The outbox ids of what `user` follows (groups and topics, see `group_outbox_ids_query/3`) that are not in `excluding` (group ids already held), at most `limit` of them, for a caller subscribing to their feeds.

# `format_actor`

# `get`

# `get_archived`

An archived group, rebuilt from its pointer: archiving deletes the group's row (`soft_delete/2`), so it has only its id and its mixins (profile, character, tree, settings…), which hang off the pointer. Built as a group, since only groups are archived. Not boundarised: callers decide who may see it, eg. with `Classify.ensure_update_allowed/3` and `include_deleted: true`.

# `get_or_create_topic`

The local topic with the username `attrs[:username]`, made the first time it is needed, with `attrs`'s `name`: for a value of a shared vocabulary that objects are classified by (eg. `music_events` for FEP-8a8e's `MUSIC`), which this instance's own objects use as remote ones do.

A local `creator` (eg. the poster of the first event to name it) is its creator, who administers, follows and pins it as with any topic they make; with a remote one (or none) it has no creator. Either way the instance's moderators administer it.

`attrs[:parent_category]` may be a function, called only if the topic is made, so a parent that is itself made on demand is made only then.

`opts` go to `create/3`: `skip_parent_create_check: true` is for a parent the calling code supplies itself, which the creator needs no `:create` on.

A topic reserved with `reserve_topics/2` is brought back rather than made, with its parent if that was reserved too, and keeps the creator it had (none).

# `get_visible`

Resolves what the viewer gets of a category: `{:ok, category, :full | :preview | :archived}`, or `{:error, :not_found}`.

`:see`/`:read` are checked separately: discoverable grants `:see`, unlisted grants `:read`. One boundarised query for the live case: `get/2` already gates on `:read`, which is exactly what a page needs, so the check belongs in the fetch rather than a `skip_boundary_check: true` load followed by a separate decision.

Archived groups still need the unchecked load, because their rule is NARROWER than `:read`: only someone who could restore one may see it, whereas `:read` would admit anyone who could read the group before it was archived.

With `settings?: true` (the group's settings were asked for) an instance admin gets the group even when they may not see it, as a preview: they have authority over what the instance hosts, so a group whose own moderators are locked out can still be fixed. Only for the settings, not for the rest of the page, and not for everyone (no `skip_boundary_check` for the visitor).

# `group_and_child_ids`

# `group_feed_ids`

Returns deduplicated outbox feed IDs for a category and its subcategories.

# `group_feed_ids_with_subtopics`

The outbox feed ids of a group and its direct subtopics, as the group page scopes its feed. Takes the group (with `:character` preloaded, else its id stands in for its outbox) and opts with `current_user`, which decides the subtopics that are listed.

Limits: one query for the subtopics, and depth 1 only (no topics of topics). When the caller already holds the subtopics (eg. the group page), call `group_feed_ids/2` with them instead, to skip that query.

# `group_of_members_circle`

The id of the group whose members circle is `circle_id`, or `nil` when it is the members circle of none.

# `group_of_object`

The group an object was published in, or `nil`.

Two sources, in order of how much they are worth trusting:

  * `tree.parent`, recorded at publish time and the canonical answer. This is what the UI reads to show "posted in X".
  * a `Category` among its tags, which is how a mention of a group marks an object.

⚠️ A post ingested into a MIRRORED community may have neither: what links it to the community is the community's BOOST of it. That is not resolvable here without a reverse query over boosts by `Category` subjects, so it is deliberately absent rather than half-done, `object_in_group?/2` answers the "is it in THIS group" question, where the group is already known and `Boosts.boosted?/2` suffices. Add the reverse lookup when a test needs a reply to inherit a mirrored community.
Returns `{:ok, object, group_or_nil}` — the object comes back carrying whatever was preloaded to answer the question, so a caller that needs it next does not pay for the same assocs twice. Tags are only loaded when `tree.parent` did not answer, so the common case stays a single preload. Accepts an id as well as a struct, since callers often hold only a `reply_to_id`.

# `group_outbox_ids_query`

A query selecting the outbox ids of groups and their topics, for a feed to keep the activities published in them (`Bonfire.Classify.FeedFilters` uses it as `feed_id IN (subquery)`).

`:all` gives every group and every topic, whether or not the topic sits in a group, local or mirrored. `{:joined, user}` gives the groups the user is a member of, as `list_joined_groups/2` finds them, and those groups' topics. Both go over Category rows, so archived groups (whose row archiving deletes) are left out, even for their members. Not boundarised: the feed checks each activity.

`{:followed, user}` gives the groups and topics the user follows, and the topics under followed groups (and `excluding:` in `opts` leaves out given group ids and their topics).

`origin` (`:local` or `:remote`) keeps the groups and topics hosted here, or mirrored from other instances, each by its own `peered` (as `Bonfire.Classify.Category.Queries.filter/2` does), so a topic needs no look at its group. nil keeps both.

# `handle_remote_collection`

Copies the member list of a group hosted elsewhere into the members circle of its mirror: the `entries` of its `members` collection, which the fetch job read as one of ours who is a member there (a group may serve its members to its members only) and the adapter hands here, with the AP id of the group as `owner`. Returns `:ok` when it applied the list, even if it named nobody we could resolve.

An item of the list is a person's id, or a `Member` that names the group, with a role: the roles of those who moderate (`moderator`, `administrator`, `creator`) also put the person in the mirror's moderators circle. Every person is added as they are, never through `join_group/3`, so nothing is followed, pinned or sent.

It reconciles: a remote person in the circle whom the list does not name is removed, from both circles, but only when the list named somebody we could resolve (an origin that could not be read is no reason to empty the circle). Nobody of ours is removed.

Nothing is read when the group's own count, or the list's total, is over `[Bonfire.Classify.Categories, :remote_members_sync_max]` (the former checked before queueing the job, the latter by the job).

# `hard_delete`

Irreversibly deletes a group or topic, and federates a `Delete` of its actor.

Named to pair with `soft_delete/2` so the two cannot be reached for by accident: archiving is reversible (`unarchive/2`) and stays local, because a federated `Delete` is not reversible and would strand every remote mirror as a tombstone we could never undo. This one is the irreversible act, so it is the one that tells other instances.

Deletion itself goes through the same generic path a user's does (`Objects.maybe_generic_delete/3`), whose epic is what emits the `Delete`.

# `hosted_here?`

Whether the group is hosted on this instance, rather than a mirror of one hosted elsewhere (where its moderators are managed, see `add_moderator/4`).

# `ignore_join_request`

Silently decline a join request: it is marked ignored (so it can still be accepted later) and nothing is sent to the requester, who can ask again. Requires `:mediate` on the group, as `accept_join_request/3` does.

# `indexing_object_format`

# `indexing_object_format_name`

# `indexing_object_format_parent`

# `invite`

Invites someone to the group by name (called by `Bonfire.Invite.Links.Invitations`): they are allowed to join, whether the group reviews joins or takes only invited people, and are told in their notifications. Unlike with a link, which they chose to use, they aren't a member until they join. Inviting them again is the same invitation.

Refused as `accept_invite_link/4` is, and for someone who is already a member (`{:error, :already_member}`). Someone on another instance is told with an ActivityPub `Invite`, or a direct message with a link if their software doesn't read that (`Bonfire.Invite.Links.Invitations.tell_by/3`, where `with_signup: true` lets them sign up here with it), and joins from their own account. They are refused for a group that doesn't federate (`{:error, :not_federated}`), which they couldn't reach.

# `invite_link_preview`

What the page of an invite link to the group shows (`Bonfire.Invite.Links.invitation/2`): the group with what its name, picture and address need, and whether the person is already a member. Checks no boundary, as whoever holds the link may see what it is for.

# `join_and_follow_group`

Join a group and follow it.

Unconditional, exactly as `leave_and_unfollow_group/3` is unconditional in reverse: both halves are attempted whatever the actor already holds, which is why each half is idempotent on its own. This is what every caller with a KNOWN intent uses — the UI Join button, the GraphQL mutation, the Masto adapter, `bonfire_ghost` — because someone pressing a control labelled "Join" means both whether or not they already followed. Status decides which control is rendered; intent decides which function is called.

# `join_group`

Become a member of a group, which is what an AP `Join` means.

Membership alone: no `Follow` edge is created, so a caller that wants the group's feed as well asks for it, and `join_and_follow_group/3` is the pair. Idempotent, since that pair calls this without checking.

A group that reviews entry gets a request typed by the `:join` verb rather than a follow standing in for one, which is what lets someone hold a pending request and a real subscription to the same group at once. A group granting neither `:join` nor `:request` refuses, rather than queueing something it will never accept.

# `join_mode`

How new members join a group, from its membership dimension.
Returns `"free"`, `"request"`, or `"invite"`.

Read from the membership slug's own `join_mode:` in `:preset_dimensions`, so adding a membership slug gives it a join mode in the same place it is defined, rather than in a list elsewhere that has to be found and updated.

These three values are a public contract, not an internal name: the Mastodon-compatible groups API returns `join_mode` verbatim and derives `Account.locked` from it.

# `joined_group_ids`

The ids of the groups `user` is a member of, in one query: the same groups `group_outbox_ids_query({:joined, user})` starts from, with no join to their characters nor their topics. Over Category rows, so archived groups are left out. Not boundarised, as these are the user's own memberships. For a page to hold once and reuse (see `list_joined_groups/2`'s `ids:` option).

# `leave_and_unfollow_group`

Leave a group, unfollowing and removing from the members circle.

# `leave_group`

Leave a group by removing membership and its sidebar pin, preserving the current follow state.

Also withdraws a pending join request, since someone leaving a group they asked to join means they no longer want in. The request is typed by the `:join` verb, so it has to be cancelled here rather than riding along with an unfollow as it did when a pending join WAS a pending follow.

# `list`

# `list_invited`

The people invited to the group by name who haven't joined yet, for someone who may invite to it (`may_invite?/2`); an empty list for anyone else. `group` has `character: [:peered]` preloaded by the caller.

# `list_joined_groups`

Lists visible, active groups the user belongs to, independently of following. Membership and optional `:search` filtering happen before pagination. Pass `ids:` (from `joined_group_ids/1`) when the caller already holds the user's group ids, to list those instead of asking the members circles again.

# `list_members`

Lists members of a group (via members circle) or topic (via followers), returning user structs.

# `list_topics_for_groups`

Lists the direct topics of several groups in one boundary-aware query.

Returns `%{group_id => [topic]}` and omits groups without visible topics.

# `list_tree`

# `listed_moderator?`

Whether an actor is listed as one of a group's moderators.

# `local_group_options`

This instance's groups as `{value, name}` options for a settings select, after an empty option (named by the `:no_value_label` opt) that picks none.

A `current_value` that isn't one of these groups (eg. a topic's id, a group's @username, or a remote group, stored before a select was offered) is added as an option, named after what it points to, or shown as is if nothing is found, so a form saved without touching the select keeps it.

Other opts (eg. `current_user`, `limit`, default 500) go to `list/2`. Costs one query for the groups, plus one to name a current value that isn't among them.

# `may_invite?`

Whether to offer `user` to invite people to `group` (`invite/4`): they hold `:invite` on it, it is hosted here, and bonfire_invite_links is there to do it. `group` has `character: [:peered]` preloaded by the caller.

# `may_trigger_resync?`

Whether a remote actor may make us re-read what a group publishes about itself (its moderators): the group itself, an actor on its host, or one listed as one of its moderators. Enough only for what is then read from the group's origin, never for applying what an activity says (see `listed_moderator?/2`).

This is the group half of `remote_moderation_authority?/3`, without the "and the object is in that group" half, for activities that act on the GROUP itself (who moderates it) rather than on an object in it.

# `maybe_sync_remote_children`

`sync_remote_children/2` for a group we mirror: when it's made or updated from its origin (`update_remote_actor/2`, which `AdapterUtils.create_remote_actor/1` calls after its transaction, so the jobs see the new mirror), and when someone here follows or joins it. At most once per group per `[Bonfire.Classify.Categories, :children_sync_interval]` (default an hour), counted from a sync that read the collection: the collection is read here and its entries fetched by background jobs, so one that can't be read is tried again on the next trigger, as is the sync when a child it queued has no mirror here yet (its fetch failed). Does nothing for a local group, whose children are all here already, or one that lists none. When someone here follows or joins a mirror of a Bonfire group whose stored actor has no `narrower` (made before groups declared it), the group's actor is fetched again first; not for other software, whose groups don't declare it, nor when the mirror is made or updated, as its actor was just fetched. A topic made in the group after that arrives on its own, as the group's `Add` of it (`ap_receive_activity/3`), which this limit doesn't hold back.

# `member?`

Returns true if the user is a member of the group (in the members circle).

# `member_counts`

Returns member-circle counts for several groups in one query.

# `member_of_groups?`

Batch-checks which of the given group IDs the subject is a member of (via the members circle).
Returns a map of `%{group_id => true}`. Single query.

# `member_role`

Returns the membership role of the user in the group:
`"admin"`, `"moderator"`, `"member"`, or `nil`.

# `members_circle`

Returns (or creates) the members circle for a group.

# `members_count`

Returns the member count for a group via its members circle, or follower count for topics.

# `members_left`

Called by whoever deletes memberships of groups behind our back (`Bonfire.Social.Graph.Follows` undoing a `Follow` that conferred one, as Lemmy's `Undo` of a `Follow` ends it) with `{circle_id, person_id}` pairs, after they are gone: a group hosted here tells its other members of each one who was a remote member of it.

# `moderates?`

Whether `user` moderates a group, or the group a topic is in: `:mediate` on the group. Not `:pin`, which members of an open group also hold, and which a moderator who never joined (as on a mirrored group) lacks on its topics.

# `moderates_post_in?`

Whether `user` moderates `group_or_id` (or the group a topic is in, `moderates?/2`) and `post` is in it (`in_group/2`): what lets a moderator act on someone's report about it. `false` for anything that isn't a group or topic, eg. a user id.

# `moderation_recipients`

Who is notified of what a group's moderators decide on (a request to join it, a report on something in it): the group itself, whose inbox is its moderation page, and each of its moderators.

# `moderators`

Lists a group's moderators: the member subjects of its `group_moderators` circle.

# `moderators_circle`

Returns (or creates) the moderators circle for a group.

# `my_membership_state`

The subject's standing in one group, for its own page: as `my_membership_states/2`, plus `:invited` for someone who may join a group that is otherwise closed to them, or reviews who joins. Else `false`.

`membership_slug` is the group's, as only those two kinds are asked about (one more boundary check, for people who aren't members). `group` has `character: [:peered]` preloaded by the caller: whether a group hosted elsewhere lets someone in is up to its origin.

# `my_membership_states`

Batch-resolves the subject's standing in each group: `true` (member), `:requested` (pending join request), or absent. At most two queries.

# `name_already_taken?`

# `one`

# `pin_scopes`

# `preload_group`

Preloads what is needed to treat a group (or category or topic) as an actor: `character: [:peered]`, which says whether it is local (read by `is_local?` and when building canonical URLs, which raise rather than guess when it is missing). `extra` adds more, eg. `:settings` for callers that read the group's own settings.

Takes what `maybe_preload` takes (a struct, a list of them, `{:ok, struct}`, an id or nil).

# `put_attrs_with_parent_category`

# `put_generated_username`

# `query_module`

# `remote_parent`

The mirror of the group a remote category names as its parent (FEP-9b2b's `broader`, in its `declarations`), made if we don't hold it yet, which may name a parent in turn. `AdapterUtils.create_remote_actor/1` calls it before opening the transaction it creates the child in, so a parent that fails to be made can't abort the child.

The FEP asks consumers to limit how far they follow `broader`, and a chain may be a cycle, so this keeps the chain of mirrors being made while waiting on their parent (`own_uri` being the one asking): one that is already in it is a cycle and not followed, and the chain goes no deeper than incoming threads may (`Fetcher.allowed_recursion?/1`, `federation_incoming_max_recursion`). A parent not followed is filed on its own next `Update`. And a parent is followed when it is on the same host as the child (`own_uri`, `on_mirror_host?/2`), or when it lists the child in its own `narrower` (`listed_by_parent?/2`).

# `remote_type`

Whether a remote `Group` actor is mirrored as a `:group` or a `:topic`, from what it declares about itself (`Bonfire.Federate.ActivityPub.Adapter.remote_declarations/1`): a GROUP when people elsewhere can join it and post into it, a TOPIC when they follow it and only its owner or moderators publish there. In order:

- it names a `broader` group (FEP-9b2b), as a Bonfire topic or subgroup does: that parent is fetched, and with no `members`, or the parent's, it is a topic; with members of its own, a subgroup, so a group
- it has a membership collection of its own (Bonfire, Mobilizon, Smithereen): a group, which keeps an archived Bonfire group a group though nobody may post there
- only its moderators post (`postingRestrictedToMods`: PeerTube channels, WordPress blogs, Lemmy's moderator-only communities): a topic
- it declares neither who moderates it nor who may join (a Flipboard magazine; forums that name no moderators still say who may follow, as Hubzilla's and Friendica's do): a topic
- otherwise a group

# `remove_member`

Remove someone from a group (moderator/admin only): the group's side of `leave_and_unfollow_group/3`.

A moderator is demoted first. Then their membership, follow, pending follow and join requests and sidebar pin all go, and the group tells a member on another instance with a `Reject` of their `Follow` and of their `Join`, so their server stops treating them as a member. They can ask to join again.

Refuses a group hosted elsewhere (`{:error, :hosted_elsewhere}`), whose membership belongs to its own instance, and the group's last moderator (`{:error, :last_moderator}`). Someone with no part in the group (no membership, follow or request) is left alone and nothing is sent.

# `remove_moderator`

Demote a moderator of a group (moderator/admin only).

Removes the user from the moderators circle; since the `:moderate` grant lives on the circle (not the user), losing membership removes the empowerment. Refuses the group's last moderator (`{:error, :last_moderator}`).

# `remove_post_from_group`

Removes a post from a group: the group's boost of it goes, so it leaves the group's feed, while the post itself survives. Allowed to the group's moderators (and admins), and to the post's own author. A post the group itself wrote has no boost to remove, so it's deleted instead (`Bonfire.Social.Objects.delete/2`).

# `reserve_topics`

Reserves the usernames of topics that are made only when first needed (eg. the topics of a vocabulary's values, `music_events`), so nobody else takes them meanwhile: each is made, with `attrs`'s `name` and `username` and the instance moderators administering it, then archived, which keeps its username, profile and grants (`get_or_create_topic/2` brings it back, and puts it under the parent it is given then). With no parent: archiving a parent would delete its children's tree rows (the tree's `parent_id` is a strong pointer to the parent's row). A username already held (by anything, live or archived) is skipped, so it can run again.

# `restore_remote`

Restores a mirror its origin deleted and then restored (an incoming `Undo{Delete}`, believed once the origin serves the group again): no permission to check here, the origin's act is the authority. The archived copy's row is recreated as `unarchive/2` does.

# `roster_audience`

Who may see the list of a group's members, from who can join it.

`:readers` where anyone can join (`join_mode/1` is `"free"`) and outsiders can read the group: the list is one click away, so hiding it would only look like privacy. `:members` otherwise: where joining needs approval or an invite the list is part of what admission protects, and where outsiders only get a preview of the group there is nothing for them to read.

The same answer decides what the web, the APIs and the federated `members` collection show.

# `roster_listed?`

Whether a group (given as the group, or its id) lists its roster to whoever asks, or only counts it.

The roster is the group's members and its followers alike, so both follow `roster_audience/1`. Anything that is not a group, a topic say, is listed.

# `roster_visibility_slug`

The visibility slug that says who can see the list of members: the group's own when the list is for readers, else `"members:private"`. For printing, through `Bonfire.Boundaries.Presets.dimension_meta/2`, so the wording is the one the group's visibility already has in the settings and the boundary editor.

# `roster_visible?`

Whether `viewer` (a user, or `nil` when signed out) may see the list of the group's members: `roster_audience/1` readers when they hold `:read` on the group, and members, moderators and instance admins otherwise.

An instance admin sees the list of a group hosted here, read-only: it gives them no `:mediate` and no access to the group's contents. A mirror's list is its origin's to show, so not there.

# `schema_module`

# `search_groups`

Searches the index for groups and topics matching `term`, then loads the hits in one query for `current_user`, which leaves out labels, archived groups and what the viewer may not see, and keeps the index's order. Returns `%{edges: categories, page_info: %{has_next_page: boolean, end_cursor: next_offset_or_nil}}`.

Returns nil when there is no search backend, or indexing is off (so the index isn't kept up to date), and each caller keeps its own fallback.

Opts: `current_user`, `limit`, `offset`, `origin: :local | :remote`, `joined: true` for only the groups the viewer is a member of, and `index: "public" | "closed"` (default public), the one search index it reads. Hits from the closed index are checked for the viewer like every hit.

# `sensitive?`

Whether a group or topic is marked sensitive (a content warning on the whole group), from its `:sensitive` mixin. The caller preloads `:sensitive` (the `:default` filters do); a not-loaded mixin reads as not marked.

# `set_auto_bell_new_users`

Adds or removes the bell hook for this group from the instance signup hooks setting. Independent of the auto-join hook, which is kept as it is.

# `set_auto_join_new_users`

Adds or removes the auto-join hook for this group from the instance signup hooks setting.

# `soft_delete`

# `sync_remote_children`

Fetches the topics and subgroups a remote group lists in its `narrower` collection, so the ones nobody here has met yet are mirrored, as the AP library fetches replies: the collection and then each entry by a background job (`ActivityPub.Federator.Fetcher.fetch_collection/2`), as many as it fetches of any collection (`[:instance, :federation_incoming_max_items]`), which is the limit FEP-9b2b asks consumers to set. Each one fetched is mirrored as any actor is, and filed under the group it names as its own `broader` (`remote_parent/2`), so one listed that names another group (or none) is mirrored but not filed here. A child the origin stops listing is left where it is.

# `sync_remote_moderators`

Populates a mirrored remote group's moderators circle from what its actor declares in `attributedTo`.

Three shapes occur in the wild, all of them captured as fixtures: a collection URL (Lemmy, PieFed, NodeBB, Mbin), an array of inline `Person` objects (Smithereen), and nothing at all (Hubzilla, Friendica), where the only validation available to a receiver is same-origin with the group.

Membership of this circle carries the `:moderate` grant, which is deliberate: the origin instance is the authority for its own community, and every effect this enables it could already produce by federating moderation activities. Where the list names a LOCAL user, the grant is the useful part, since they can then moderate the mirror through our own UI.

Re-run on every fetch rather than only at creation: Lemmy re-syncs its list each time, and a stale moderator list is worse than none. A moderator we cannot resolve (an actor on a dead instance) is skipped rather than failing the group.

# `topic_choices`

What the topics modal (shown after following, belling, unfollowing or un-belling a group) offers: `%{topics: [topic], on_ids: [id], needs_follow_ids: [id]}`.

The topics are the group's direct visible ones, narrowed by `mode`:

- `:follow`: all of them, with those already followed in `on_ids` (shown with the Follow button in its following state).
- `:bell`: all of them, with those already ringing in `on_ids`, and in `needs_follow_ids` the mirrored ones neither followed nor requested, since their posts only reach us through a follow (shown with the Follow button, and a locked bell until it is pressed).
- `:unfollow` and `:unbell`: only those followed, or belled, with an empty `on_ids`.
- `:boundaries` (offered to a moderator after saving the group's boundary settings): all of them, with an empty `on_ids`, to be given the group's new boundaries.

Three queries at most (the topics, then one batch lookup of what is already on, and in bell mode, for mirrored topics only, one batch follow lookup and one request lookup each). `Bonfire.Notify` is asked rather than called, since this extension does not depend on it.

# `try_several_usernames`

# `unarchive`

Restores an archived group (`soft_delete/2`): recreates its row, which archiving it through its pointer deleted, and re-indexes it. Gated by the same `ensure_update_allowed/2`, asked about the archived pointer.

# `unfollow_group`

Stop following a group's feed, keeping membership.

The reverse of `follow_group/3`, and its own function rather than a bare `Follows.unfollow/3` because the reverse direction is where side effects accumulate, as `leave_group/3` unpinning from the sidebar already shows, and there is nowhere to put them on a pass-through.

# `update`

# `update_local_actor`

# `update_remote_actor`

# `username_with_parent`

# `with_moderators_resynced`

Runs `action`, a moderation action a remote actor sent about a group we mirror or something in it, and if it is refused, re-syncs that group's moderators from its origin and runs it once more.

Our mirror knows a group's moderators from its last sync (when fetched, and on its relayed `Add`/`Remove`), so a moderator added since, whose `Add` we missed, would otherwise be refused until the group is next fetched. The origin decides who moderates, so a stranger gains nothing but a fetch, which is why it happens at most once per group per `[Bonfire.Classify.Categories, :moderators_resync_interval]`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
