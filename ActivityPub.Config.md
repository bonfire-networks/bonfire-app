# `ActivityPub.Config`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/config.ex#L1)

# `actors_and_collections`

# `addressed_only_activity_types`

Activity types delivered to the actors they address only, never fanned out to the sender's followers: the answer to a request, a follow, a like, an invitation, and the `Undo` of any of them. Read when an activity is published, so it can be changed at runtime.

# `all_supported_activity_types`

# `as_local_public`

# `bare_object_activity_types`

Activity types whose `object` always goes out as a bare id, because implementations type it as a link and fail on an embedded copy: the actor of a Follow, Block, Join or Leave (eg. Lemmy's `ObjectId<ApubCommunity>`, Mastodon's URI). A Like is not in the list: its liked object goes out as a bare id only when a recipient is a Group (see `Transformer.prepare_outgoing/2`), since Lemmy's `Vote.object` is an `ObjectId<PostOrComment>`, so a vote with the whole post or comment in it matches no `AnnouncableActivities` variant and the inbox answers HTTP 400. Read at compile time, since `Transformer.prepare_outgoing/2` matches on it in a guard.

# `collection_types`

# `delete`

# `env`

# `federating?`

# `get`

# `get`

# `get!`

# `inline_collection_types`

Collections served whole, items inline and no `first`, because the implementations that read them do not follow pages (see `ObjectView.render("collection.json", …)`). Only suitable for collections that stay small.

# `is_in`
*macro* 

For matching against the above list in guards 

e.g.: `def handle_incoming(%{"type" => type} = data, opts) when is_in(type, :supported_actor_types)`

or: `def handle_incoming(%{"type" => ["Object", "Video"]} = data, opts) when is_in(type, :known_object_extra_types)`

TODO: use runtime config

# `known_fetchable_type?`

Checks if the given type (or any of list of types) is known, i.e. supported by the instance. Does not include collections.

# `known_object_extra_types`

# `known_object_fetchable_types`

# `ordered_collection_types`

Collection types served as `OrderedCollection` rather than `Collection` (order is significant — e.g. MLS keyPackages, Mastodon featured).

# `public_uri`

# `public_uris`

# `put`

# `reject_unsigned?`

Whether our objects may only be fetched with a valid signature, at least in part (see `signed_fetch_required/0`).

# `signed_fetch_required`

Which fetches of our objects need a valid signature, from `:reject_unsigned`:

- `false`: none.
- `true`: all of them, except an actor's own document when the adapter would serve that actor to anyone (see `ActivityPub.Federator.Adapter.federate_actor?/3`). Answered as `:except_public_actors`. Servers that don't sign their fetches (eg. Lemmy before 1.0) can then still find our public actors and read the keys that verify what we send them.
- `:all`: all of them, actors too. Also what the adapter's `require_signed_fetch?/0` asks for.

# `singleton_collection_types`

Collection types that are singleton-per-actor — addressed by the owner actor's id (uuid). e.g. keyPackages, featured.

# `skip_activity_types`

Incoming activity types we receive but never store or hand to the adapter, because nothing models them (eg. PeerTube `View` pings, which arrive again and again). They are skipped before `Object.insert`. Read at compile time, since the guards in `Transformer.handle_incoming/2` and the adapter's `Incoming.receive_activity/1` match on it.

# `supported_activity_types`

# `supported_actor_types`

# `supported_intransitive_types`

# `type_in?`

For matching a type or list of types against configured types (atom fun name) or an explicit list

---

*Consult [api-reference.md](api-reference.md) for complete listing*
