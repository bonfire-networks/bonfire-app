# `Bonfire.Federate.ActivityPub.Adapter`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/adapter/adapter.ex#L2)

Adapter functions delegated from the `ActivityPub` Library

# `activity_exists?`

Whether another interaction of this type by this actor with this object would be a duplicate, so the lib can discard it before ingesting it.

The module that owns the interaction answers when it defines `duplicate?/2`, by the rule it applies to a local one (`Bonfire.Social.Boosts.duplicate?/2`: a repeat boost as `can_reboost_after` allows). Otherwise it is answered from the EDGE, not from stored activities, which is what makes a repeat-after-undo work: `Boosts.unboost/3` deletes the edge, so a genuine re-announce is not suppressed, while a remote's dual emission (two announces of the same object, seconds apart) is.

# `adapter_handles?`

# `base_url`

# `collection_items`

# `collection_total`

# `count_followers`

# `count_following`

# `external_followers_for_activity`

# `federate_actor?`

# `federation_allowed?`

# `filter_federation_allowed`

# `forward_to_followers_of_actors`

Whose followers get `received`, a remote reply to `post` (or an edit or a deletion of one), forwarded to them (ActivityPub 7.1.2, see `ActivityPub.Federator.Forwarder`): the local authors of the post and of its ancestors, and the local boosters and quoters of the post (`AdapterUtils.local_actor_ids_to_forward_to/1`).

`:relayed_by_group` when a group we host relays `received` already, by the group relay's own rule: a `Create` the group is addressed in, or whose thread is in it, which its auto-boost announces (`AdapterUtils.local_group_audiences/2`, as the incoming post is placed by); anything else the group announces (`AdapterUtils.group_announce_target_of_activity/1`).

# `get_actor_ap_ids_by_ids`

URI-only sibling of `get_actors_by_ids/1` (for AP collection pages): one batched load + preload,
no actor formatting, nothing written to the actor cache. Input order kept; unknown ids dropped.

# `get_actor_by_ap_id`

# `get_actor_by_id`

# `get_actor_by_username`

# `get_actors_by_ids`

# `get_follower_local_ids`

# `get_follower_local_ids`

# `get_following_local_ids`

# `get_following_local_ids`

# `get_locale`

# `get_multi_tenant_context`

# `get_or_create_service_actor`

# `get_redirect_url`

# `handle_activity`

Process incoming activities

# `handle_remote_collection`

# `items_listed?`

# `local_actor_updated`

For updating an Actor in cache after a User/etc is updated

# `maybe_create_remote_actor`

# `maybe_delegated_user`

The local user that a signature-authenticated remote `signer` may publish as through
`local_actor`'s C2S outbox, or nil when that is not allowed.

Optional lib callback: returning the identity (rather than a yes/no) keeps the user lookup on our
side. See `Bonfire.Federate.ActivityPub.ActorDelegation` for the policy.

# `maybe_publish_object`

# `redirect_to_actor`

# `remote_declarations`

What an actor declares about ITSELF, which the flattened profile params do not carry.

Built in one place and passed under one key, because an actor reaches us two ways (created on first sight or updated on a later fetch).

Vendor vocabularies are already normalised by the AP library (`ActivityPub.Federator.Transformer.fix_openness/1` fills `openness` in from AS2's `manuallyApprovesFollowers`), so this only picks fields, it does not translate them.

# `require_signed_fetch?`

# `set_multi_tenant_context`

# `transform_outgoing`

# `undelete_remote_actor`

Restores our copy of a remote actor that its origin deleted and then restored (`Undo{Delete}`, once the origin serves it again). Found by its `Peered` URI, a mixin that survives the deletion, and handed to its character module's `restore_remote/1` (eg. a mirrored group, archived when its origin deleted it).

# `update_local_actor`

# `update_remote_actor`

# `update_remote_actor`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
