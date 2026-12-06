# `Bonfire.Classify.Boundaries`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/boundaries/classify_boundaries.ex#L1)

Manages the 4 boundary dimensions for groups:
  1. membership   — who can join
  2. visibility   — who can see/read the group
  3. participation — who can post/interact
  4. default_content_visibility — how posts in the group federate (stored in group settings; used to pre-populate the composer's boundary selector when posting in the group)

The first 3 dimensions are applied as preset ACL bundles on the group object itself.
For `preview*` visibility slugs an extra per-group :read grant is added to the group's own members circle, since "see but not read for non-members" requires a targeted circle grant that can't be expressed as a global ACL bundle.

`default_content_visibility` is only stored in group settings — the post's own boundary is set at publish time by the smart input using `to_boundaries`.

# `acl_ids_for_published_in`

The ACLs that come with publishing in a group, to attach to the post alongside its own boundary: always the group's moderators ACL, so its moderators can moderate what is published in it, and the group's shared members ACL when its default content visibility is members-only, the same case in which `post_circles_for_group/1` used to address its members and moderators on each post.

Only for what is published INTO the group (its tree parent), never for something shared into it, whose author did not hand it to the group's moderators.

# `apply_changes`

Resolves a boundary change request and applies it, in one pass.

The entry point for both the group settings UI and the GraphQL API, so that the same request produces the same boundaries whichever asked. See `resolve_changes/2` for how the three kinds of change layer.

# `apply_parent_boundaries`

Gives a topic its parent group's audience: the group's visibility, whether it federates, and the role its members circle holds. The one place that does it, for a topic made now (`init_topic_visibility/3`) and for one that catches up with a group whose boundaries changed (`apply_to_topics/3`), so the two can't diverge.

Safe to re-run: the topic's current dimension ACLs are replaced, and the members circle's participation role is regranted, not added. `creator` is whoever acts (a person, or the topic itself once the caller has checked who may).

# `apply_to_topics`

Applies a group's boundaries to the given topics (ids) of it, which only copy them when they are made. Checked once, as for changing the group's settings (`Bonfire.Classify.ensure_update_allowed/2`); only direct topics of the group are touched, whatever ids are sent. `{:ok, ids}` of the topics applied to.

# `archive_recipients`

Who an archive's `Delete` goes to: the group's followers elsewhere, read BEFORE archiving, as the delete epic reads them before deleting (`Bonfire.Social.Acts.Objects.Delete`). The `Delete` is addressed to the group's followers collection, which can't be resolved once the group is archived, so delivery would find nobody to send it to.

# `cascade_from_membership`

Returns the default visibility and participation slugs when a membership slug is selected.
Used by UI components to cascade dimension defaults.

# `default_content_visibility_for`

Returns the default `default_content_visibility` slug for a given group visibility slug.

A `global` group is federated by definition, so its posts default to `public`. This is also the default every MIRRORED remote community currently lands on, since `Categories.create_remote/2` cascades an open membership to `global` visibility: a post written into a mirror exists in order to be sent back to that community, so a non-federating default there means the post never leaves.

# `default_participation_for`

Returns the participation slug for a group that states a visibility but no participation of its own, since who may post follows from who may read.

A visibility that withholds `:read` from non-members gives `group_members`: a contributor role carries `:read`, so contributing-by-default would hand the content to the very people the visibility keeps it from. Other local visibilities give `local:contributors`. `nil` leaves the choice to `resolve_dims/1`, which falls back to `group_members`.

# `dims_from_layer2_overrides`

Translates a layer2 toggle override map (e.g. `%{discoverable: true}`) into updated
dimension slug attrs. Mirrors `apply_layer2_to_primitives` in the group boundary editor UI.

TODO: currently hardcoded — should be config-driven (see `layer2_from_dims/1`).

# `disabled_dcv_scopes`

Returns scope strings (e.g. `["global", "nonfederated", "archipelago"]`) that should be disabled in the DCV scope selector based on the current group visibility slug.

# `disabled_default_content_visibility_options`

Returns the `default_content_visibility` slugs to disable for a group visibility slug: those that `cap_post_audience/2` would change anyway, so the settings offer only defaults that publishing keeps.

# `disabled_options_by_reach`

Returns the `:membership` or `:participation` slugs to disable for a group visibility slug: those letting people wider than who can reach the group join freely or post (eg. `open` or `anyone` in a group only users of this instance can see, or a public one that doesn't federate), per the `:participant_scopes_by_reach` config. The others (`on_request`, `invite_only`, `group_members`, `moderators`) are never disabled.

# `federated_scope?`

Whether a visibility preset federates, so people on other servers can find the group by its address: any scope but those kept to this instance.

    iex> Bonfire.Classify.Boundaries.federated_scope?("global")
    true
    iex> Bonfire.Classify.Boundaries.federated_scope?("nonfederated")
    false
    iex> Bonfire.Classify.Boundaries.federated_scope?("local:preview")
    false

# `grant_member_access`

Public so the backfills of groups scaffolded before members were granted access can call it. Safe to re-run, as `regrant_role/4` clears only the participation roles. `creator` is whoever acts, and may be the group itself.

# `grant_parent_members_follow`

Lets a topic's parent group members follow it when the group's visibility carries no `:follow` (a members-only group), as a topic made today is set up (`grant_parent_members_access/4`). For topics made before that, by `Bonfire.Classify.TopicMembersFollow.DataMigration`. Safe to re-run: the grant is an upsert.

# `group_default_preset`

Default group preset slug, from `:bonfire_classify, :group_default_preset` config.

# `group_preset_order`

Ordered list of group preset slugs, from `:bonfire_classify, :group_preset_order` config.

# `init_boundaries`

Initialises all boundaries for a newly created category. Called once from `Categories.do_create`.

For `:group` type: creates the members circle, resolves and applies dimensional ACLs, grants the creator `:administer`, grants the members circle access, and stores `default_content_visibility`.

For other types: just grants the creator the `:administer` role on the category.

# `layer2_from_dims`

Derives the layer2 toggle state from a group's current dimension slugs.
Mirrors the logic in `Bonfire.UI.Groups.GroupBoundaryEditorLive.derive_layer2_state/2`.

TODO: `:discoverable`, `:nonmembers_may_post`, `:federate` mappings are currently hardcoded here and in `dims_from_layer2_overrides/2`; they should instead be driven by config (e.g. each `layer2_toggles` entry declaring which dim key/value it maps to).

# `layer2_locked?`

Whether a Layer 2 toggle is locked for the given preset (from `layer2_locked` in the preset's config).

# `layer2_toggles`

Layer-2 toggle definitions from `:bonfire_classify, :layer2_toggles` config. The `label`/ `description`/`help` strings use `l/1` in config (evaluated once at boot under the default locale), so they're re-localised per-request for display via the shared `localise_tree/3`.

# `list_post_audiences`

Lists the post audiences to offer in a group, its default first: the group's default and the broadest audience it allows, both through `cap_post_audience/2`, then members and moderators, only in a group hosted here that doesn't federate (per the `also_offered` config). Topics use their parent group's.

# `list_reply_audiences`

Lists conservative reply audiences: inherited access, and group audiences already present on the parent. Public parents may also narrow to members. Members and moderators are offered only where the group's new posts are offered `members:private` and `moderators` (`also_offered/1`). Denials are retained when publishing.

# `local_ap_actor`

The AP actor of a group we host that has already federated, or nil: what an outgoing `Update` or `Delete` of the group is about.

Only for groups we host: `apply/3` is also what applies a MIRRORED group's declarations on the way in, where announcing them would be speaking for someone else's community. And only once it has an actor: an `Update` for a group that never federated has nobody to reach and nothing to update, and serialising its actor to send one would GENERATE signing keys for a group that never needed them.

# `maybe_federate_actor_update`

Federates an actor `Update` for a group whose actor has changed.

A group's rules are part of what its actor DECLARES (`postingRestrictedToMods`, `openness`, `manuallyApprovesFollowers`, the moderators collection), so a change to any of them is an actor `Update` — without one, a remote mirror keeps enforcing whatever the group declared when it was first fetched. Called for a dimension change here, and from `Categories.update/4` for a profile edit (name, summary, images), which a mirror otherwise keeps showing as it was.

Only for groups we host: `apply/3` is also what applies a MIRRORED group's declarations on the way in (`Categories.update_remote_actor/2` → `reapply_remote_declarations/2`), where announcing them would be speaking for someone else's community. The push gates on the group's own boundaries too, so a nonfederated one stays silent.

# `maybe_federate_archive`

Federates the `Delete` that announces archiving a group, from `user`, who archived it.

Archiving is what Lemmy calls deleting a community: reversible, by an `Undo` of this `Delete`. Sending it also stores the tombstone the group is served as until it is unarchived, which is what lets a peer verify the `Delete` (it acts on one only once the origin stops serving the object). `ap_actor` is read by the caller BEFORE archiving (`local_ap_actor/1`), since an archived group is no longer found by the lookups that format its actor.

# `maybe_federate_unarchive`

Federates the restoring of an archived group (`Categories.unarchive/2`), from `user`, who restored it: an `Undo` of the archive's `Delete`, then an actor `Update` (`Outgoing.push_undelete/2`). Only for groups we host, once restored, so the group's lookups find it again.

# `post_boundary_options`

Enforces a published-in group's audience ceiling and shared ACLs. Replies inherit their parent's audience and denials, or select a validated narrower group audience.

# `post_circles_for_group`

Returns the circles to include when publishing a post in a group: the group itself, for feed targeting. Its members and moderators aren't addressed on each post, as they get in through the ACLs that come with publishing in it (`acl_ids_for_published_in/1`): the moderators ACL always, and the members ACL when the group's default content visibility is members-only.

# `read_default_content_visibility`

Reads the stored `default_content_visibility` from the object's settings.
If the object has no stored value (e.g. a topic/subcategory), falls back to
the parent category's setting, so topics inherit their parent group's DCV.

The object's OWN `:settings` are preloaded first, because `Settings.get(scope: …)` reads what is on the struct and never loads it: handed a group whose settings assoc is unloaded, it returns the default, so a group with a perfectly good stored value reads back as having none. Callers pass whatever the page assigned (`group_live.sface` hands over `@category`), so this cannot assume a loaded assoc. `preload: false` is for the recursive parent call, which was already loaded with its settings.

# `replace`

Sets a group's four boundary dimensions to exactly these, applying the ACL presets and storing `default_content_visibility` in the group's settings.

REPLACES rather than merges: a dimension this map does not name is not left alone, it goes to `resolve_dims/1`'s default. So `replace(group, creator, %{membership: "open"})` also resets the group's visibility to `local:unlisted`. Callers who mean "change these, keep the rest" want `apply_changes/4`.

The caller that wants exactly this is a mirrored remote group (`Categories.reapply_remote_declarations/2`): the remote community is the authority on its own rules, so when it stops declaring something the mirror should fall back to the default rather than keep what it last said.

## Examples

    iex> Bonfire.Classify.Boundaries.replace(group, creator, %{
    ...>   membership: "on_request",
    ...>   visibility: "preview",
    ...>   participation: "group_members",
    ...>   default_content_visibility: "public"
    ...> })

# `resolve_changes`

Resolves a boundary change request into dimension slugs.

A caller expresses a change in up to three ways, and they layer in this order: a `:preset` names a whole set of dimensions, `:dims` overrides individual ones, and `:overrides` are the layer-2 toggles, which are read back OUT of the dimensions they enact. Anything a caller does not mention keeps `current_dims`.

Pure, so the create path can put the result into its create attrs while the edit path hands it to `replace/4`. Both then apply ONCE: resolving the toggles here rather than re-applying afterwards means a request that names both a preset and a toggle does not write the group's boundaries twice, with the second write reading the first back through lossy detection.

Returns `{:ok, dims}`, or `{:error, reason}` when a dimension is named but left empty. A slug the dimension doesn't offer is refused when the dims are applied (`resolve_dims/1`), which creation and `replace/4` both go through.

# `unchosen_dims`

The group boundary fields a request names but leaves empty (`""`), eg. one a visibility pick cleared in the form: saving refuses them rather than filling in a default for the person. A field the request doesn't name isn't one of them (a preset or the defaults supply it).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
