# `ActivityPub.Object`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/object.ex#L1)

# `t`

```elixir
@type t() :: %ActivityPub.Object{
  __meta__: term(),
  activity: term(),
  authenticated: term(),
  data: term(),
  data_received: term(),
  delivered_to: term(),
  id: term(),
  inserted_at: term(),
  is_object: term(),
  local: term(),
  object: term(),
  pointer: term(),
  pointer_id: term(),
  public: term(),
  relayed_by: term(),
  signed_by: term(),
  updated_at: term()
}
```

# `accepted_local_follow?`

Whether an actor of ours follows the actor `followed`, and was accepted: one query that only checks for a Follow of ours to it in the state an Accept leaves it in.

# `activity_object_url`

A second id for the SAME stored announce, under which it is served in its FEP-1b12 shape (wrapping the activity) rather than its compat shape (wrapping the object).

A group relay goes out as both shapes, since Lemmy and the threadiverse only accept the wrapped one while the Pleroma, Misskey and GoToSocial family only accept the other. Each copy needs its own id, or two different documents claim to be the same activity; but neither needs its own row, because the id decides which shape we render for a single stored activity.

Derived from the canonical id rather than minted separately, so the pair stays recognisably one thing, and so serving it is a path match rather than a lookup table.

# `actor_from_data`

# `actor_id_from_data`

# `all`

# `apply_to_object_and_history`

# `changeset`

# `changeset`

# `common_changeset`

# `count_inbox_for_actor`

How many activities an actor's inbox holds — see `count_outbox_for_actor/1`.

# `count_inbox_for_instance`

How many activities the instance's shared inbox holds — see `count_outbox_for_actor/1`.

# `count_mls_messages_for_actor`

How many MLS messages an actor holds — see `count_inbox_for_actor/2`.

# `count_outbox_for_actor`

How many items an actor's outbox holds.

`totalItems` is otherwise the length of the page just fetched, which reports 10 however much is there, and a truthful count is also what makes a `last` page number computable. Cached briefly, see `ActivityPub.Utils.cached_page_count/2`.

# `count_outbox_for_instance`

How many activities the instance's shared outbox holds — see `count_outbox_for_actor/1`.

# `delete`

# `do_insert`

# `do_set_cache`

# `do_update_existing`

# `fetch_latest_activity`

# `fetch_latest_block`

The latest `Block` of `blocked` that is the `blocker`'s own. One they made on behalf of a `target` (a group's ban) is not: see `fetch_latest_block_on_behalf_of/2`.

# `fetch_latest_block_on_behalf_of`

The latest `Block` of `blocked` made on behalf of `target` (an AP id), whoever made it, as a group's ban may be lifted by another of its moderators. Who may lift it is for the adapter to check. Reads the `Block`s of that person through the index on the object id.

# `get_activity_for_object_ap_id`

# `get_ap_id`

# `get_cached`

# `get_cached!`

# `get_existing_announce`

Retruns an existing announce activity if the notice has already been announced

# `get_existing_flags`

The `Flag`s `actor` sent about `object_id`. A report names what it is about in a list (an account and statuses, Mastodon's shape) or as one id (Lemmy's), so both are matched.

# `get_existing_like`

Returns an existing like if a user already liked an object

# `get_existing_likes`

Every Like `actor` sent of `object_id`: one, unless a race of incoming workers stored more.

# `get_follow_activity`

The Follow of ours that an Accept or Reject answers: the one its `object` names, else (for an Accept, which gives `to`) the one we have pending to the answering actor, see `get_pending_follow/2`.

# `get_inbox_for_actor`

# `get_inbox_for_instance`

# `get_mls_messages_for_actor`

An actor's `mls:messages` collection (per the MLS-over-ActivityPub spec): their inbox filtered to
MLS-related types, so an E2EE client can skip scanning the whole inbox.

Reuses `get_inbox_for_actor/3` (same addressing/ordering/paging seam). Differs in that it:
- filters to the configured MLS types — `:mls_message_object_types` matched against the wrapped
  object's type (application messages are a `PrivateMessage`/`PublicMessage` object wrapped in a
  `Create`), and `:mls_message_activity_types` against the activity's own type;
- skips the draft/scheduled `published <= now()` gate (`only_published: false`) — gating on
  `published` could hide an in-order message and break MLS group/ratchet state.

# `get_outbox_for_actor`

# `get_outbox_for_instance`

# `get_pending_follow`

The Follow of ours that is still pending to the actor `followed`, sent by one of the actors `to` names (an id, or a map or actor holding one). `nil` when there is none, so an answer from an actor we never followed, or addressed to somebody else, matches nothing.

# `get_uncached`

# `hard_delete`

# `hashtags`

# `held_ancestors`

The posts up an object's reply chain (its `inReplyTo`, then that one's, and so on), nearest first, as far as we hold them. Nothing is fetched, and a chain that loops back ends there.

# `invalidate_cache`

# `is_deleted?`

# `is_suspended?`

Whether an actor's document says its origin suspended it (Mastodon's `suspended: true`), which, unlike a deletion, its origin can lift.

# `list_cached`

Batched sibling of `get_cached/1`: resolves many binary refs (ap_id URIs / pointer ULIDs / uuid
ids) with **one query per kind** for the cache misses (no N+1), populating the cache the same way
`get_with_cache` does (so later `get_cached` calls hit), and returning results **in input order**.
Missing refs are dropped unless `opts[:keep_nil]` is true.

# `make_tombstone`

# `many`

Loads every row `query` finds, as `repo().all/1` does, each with its `data` merged as `one/1` says.

# `maybe_upsert`

# `normalise_tos`

# `normalize`

# `normalize_actors`

# `normalize_params`

# `object_url`

# `one`

Loads the one row `query` finds, or `nil`, as `repo().one/1` does, with its `data` as callers expect it: a signed document is stored as it arrived (`data_received`), with only what normalisation changed in `data`, as a merge patch (`ActivityPub.Object.MergePatch`), so its `data` here is the two merged. Every load of `ap_object` rows goes through this or `many/1`.

# `prepare_data`

Prepares a struct to be inserted into the objects table

# `put_authentication_meta`

Sets how a delivery was vouched for on a struct, from the options its handling carried (see `ActivityPub.Safety.authentication/1`). For the adapter, which is handed the struct; `signed_by` is not stored.

# `put_object_authentication_meta`

Like `put_authentication_meta/2`, for the object a `Create` carries.

# `query`

# `received_document`

A row's original (`data_received`) as it reached us. A `Create` or `Update` is stored with only its object's id (`without_held_object/2`), and gets the object's original put back. `nil` when there is no original, or the object's row no longer has one: it was edited or deleted since, and then the activity's original was dropped too.

# `replace`

Replaces the data and the `authenticated` value of an object we hold with a copy of it. Whether a copy should is for `ActivityPub.Safety.replaces?/3` to say; this only does it.

# `replies_ids`

# `retry_of?`

Whether `stored` is what an earlier attempt at the same delivery left: the activity `received`, stored, with nothing made of it by the adapter, which failed (eg. something it had to fetch was down). It then goes to the adapter again, where a duplicate would not. Only on another attempt of the job, which says so with `retrying: true` in `opts`.

# `set_cache`

# `signed?`

Whether a document carries a proof or an LD signature of its own, so it can be verified alone.

# `swap_object_with_tombstone`

# `undone?`

Whether `actor` undid the activity with id `activity_id`: an `Undo` of it by them is stored. One indexed lookup, on the id of what the `Undo` is about.

# `update_and_set_cache`

# `update_changeset`

# `update_existing`

# `update_state`

Updates a follow activity's state (for locked accounts). An object that is no activity (an `Event` that is accepted or rejected, say) has no state to update, and is returned as it is.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
