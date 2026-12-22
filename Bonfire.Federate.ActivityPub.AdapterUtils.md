# `Bonfire.Federate.ActivityPub.AdapterUtils`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/adapter/adapter_utils.ex#L2)

# `activity_character`

# `actor_collection`

# `actor_pointer_id_from_url`

Extracts the ULID from a Phase-2 type-based local actor URL of the form `<base>/pub/<type>/<ULID>`
(where `<type>` is one of ["person", "group", "organization", "service", "application"]), including its sub-collection and key
URLs (`.../<ULID>/inbox`, `.../<ULID>#main-key`). Returns nil for anything else.

# `add_to_circle_by_uri`

Resolve a URI, @handle, or bare domain and add the result to a circle.

Returns `{:ok, subject}` where subject is the actor or instance circle that was added.

# `addressed_author_followers_circle_ids`

The id of the author's own followers circle, in a list, when an incoming activity is addressed to the author's followers collection, else `[]`. A local user's follow of the author adds them to that circle, so it stands here for the collection.

Only the author's own collection maps. Another actor's followers collection (eg. of someone the author replies to) is a list that only that actor's server holds, and we can't resolve it: our circle of that actor's followers holds only the followers we know of, and the author may not be allowed to address them. So those are left out, and only the local users named directly get the object.

# `addressed_to_author_followers?`

Whether an incoming activity is addressed to its author's own followers collection (as a followers-only post is, and a direct message never is). The collection is the one the author's actor states in its `followers`, whatever its URL. Pass the `object` when it isn't embedded in the activity, since some servers (eg. Friendica) address only the object to the author's followers.

# `all_activity_recipients`

# `all_actors`

# `all_known_recipient_characters`

# `all_object_recipients`

# `allow_service_character_fallback`

# `also_known_as?`

Checks whether two actors share a verified alias relationship by consulting AP actor data
from the cache. Returns true if any of the following holds:
- `target_actor.alsoKnownAs` contains `local_ap_id`
- `target_actor.movedTo` == `local_ap_id`
- `local_actor.alsoKnownAs` contains `target_actor.ap_id`

Returns false (not a crash) when actor data is missing or unreachable.

# `announce_by_group`

The group found by `group_announce_target/1` announces `activity` to its followers. Nothing for `nil`.

# `ap_base_url`

# `ap_build_outgoing_object`

Builds the params an outgoing object type hands to `ActivityPub.create/1` or `ActivityPub.update/1`, through the steps every post-like type repeats: recipients (`determine_recipients/4`), the `Note` content (`Bonfire.Social.PostContents.ap_prepare_object_note/7`), media (`Bonfire.Files.ap_merge_media/3`), the interaction policy (`ap_prepare_outgoing_interaction_policy/3`) and addressing (`put_addressing/2`).

What is specific to the type goes in `type_fun`, called as `type_fun.(note, context)` once the content and media are in, and returning `{object, extra_params}`: the AP object reshaped (its own type and fields, its `id`) and a map of further params to merge in (eg. `published`, `context`). `context` is `%{actor: ..., context: ..., reply_to: ..., recipients: ...}`. The interaction policy is merged into the object after `type_fun`, and the addressing is put last.

`subject` is the Bonfire character the object is published by, and `object` has to be preloaded as the steps above need it (`:post_content`, `:media`, `:replied`...). Returns `{:ok, params}`, or the error of looking up the actor.

Options:

  * `:actor` — the `ActivityPub.Actor` of `subject`, when the caller already has it (looked up otherwise)
  * `:content_subject` — what the content and the interaction policy are prepared for in place of `subject` (default `subject`)
  * `:recipients_opts` — options for `determine_recipients/4` (`:cc`, `:verb`)

Lives here, rather than in a module of its own, since it only composes functions of this module and its siblings' callers already reach for it.

# `ap_incoming_interaction_policy_to_verb_grants`

An incoming object's `interactionPolicy` as `to_circles` entries granting or denying single verbs, `{circle, verbs: [verb: true | false]}`, per policy key:

1. key absent: nothing, the object's own boundary decides;
2. `automaticApproval` lists a circle (Public, the author's followers, who the author follows): its verbs, and only those, for that circle;
3. only the author listed, and nobody else under `manualApproval`: its verbs denied to local users (on a private object that includes its recipients, as the author asked);
4. only the author listed, others under `manualApproval`: nothing, the defaults apply (quoting and following send requests, and other activities may be accepted or rejected by the remote author).

What the object's boundary already gives, or already withholds, is dropped when it's cast (`Bonfire.Boundaries.Acls.prepare_cast/3`), so only what changes someone's permissions is kept.

# `ap_object_for_federation`

The AP object of a Bonfire object (a struct or an id) for federating an activity about it, found among the AP lib's rows or else, when `ActivityPub.Pruner` deleted the row of a remote object we still hold, fetched again from its AP id (kept as the `Peered` canonical URI).

Limitations: the refetch is a network request to the object's origin, so it fails (as `{:error, :not_found}`) when that is gone or unreachable, and nothing is federated then; a local object that never federated has no AP id, so is not found either.

# `ap_object_web_url`

Returns the web page URL of an AP object from its `url`, which can be a string, a Link, or a list of either. Prefers a Link with `mediaType` `text/html`, then the first URL.

    iex> Bonfire.Federate.ActivityPub.AdapterUtils.ap_object_web_url(%{"url" => [%{"href" => "https://a.local/x.mp4", "mediaType" => "video/mp4"}, %{"href" => "https://a.local/x", "mediaType" => "text/html"}]})
    "https://a.local/x"

    iex> Bonfire.Federate.ActivityPub.AdapterUtils.ap_object_web_url(%{"id" => "https://a.local/objects/1"})
    nil

# `ap_outgoing_subject`

Who an outgoing object is published as: `subject`, else the object's creator (or the activity's subject), with the actor type and locality loaded, which the interaction policy and canonical URLs need. Returns nil when there is none.

# `ap_prepare_outgoing_interaction_policy`

The AP fields stating who may interact with an outgoing object: `interactionPolicy` (what Mastodon reads) and `commentsEnabled` (what the PeerTube family reads), both derived from the same boundary check so they cannot contradict each other. Returned as a map for the caller to merge into the object. Pass `mentioned_characters:` (from `determine_recipients/4`) so a verb its mentioned recipients may all do isn't stated author-only on an object the public can't reach.

# `apply_fun_style`

# `character_ap_readable?`

Whether the character's own boundaries permit federating it as an actor.

Eg. groups/topics preset visibility grants or explicitly denies the `activity_pub` circle, which is the source of truth for whether a group federates (see `Bonfire.Classify.Boundaries.sync_activity_pub_visibility/3`). The subject checked must be the `activity_pub` circle, NOT guest, so nonfederated group visibilities deliberately let web guests see/read while denying federation. 

# `character_id_from_actor`

# `character_module`

# `character_to_actor`

# `collection_owner_candidates`

Actors an activity names that might own a collection it targets: its `actor`, plus everyone it addresses.

The owner of a collection is whoever DECLARES it, which need not be the activity's actor: a moderator adding another moderator acts on the COMMUNITY's collection, and names the community in `cc`. So these are candidates only, never an answer: what identifies an owner is that actor's own data pointing at the target, which a caller has to check.

# `collection_target_id`

The id of the collection an activity targets, whether it arrived as a bare URL or was already fetched into an object by `Incoming.receive_activity/1`.

# `create_author_object`

# `create_remote_actor`

# `determine_recipients`

Determines the ActivityPub addressing for an outgoing object, from its boundaries.

Returns `%{to: [...], cc: [...], bcc: [...], mentions: [...]}`, where the lists of addresses are AP ids and `mentions` are `ActivityPub.Actor` structs that should ALSO be rendered as `Mention` tags.

The distinction between `cc` and `bcc` is deliberate:

  * `cc` holds recipients it is fine for every receiving instance to see — the mentioned actors and the thread/reply-to authors, all of whom are already discoverable from the thread
  * `bcc` holds the boundary-granted recipients (e.g. members of a circle a custom boundary grants see+read to). Keeping them out of `cc` avoids leaking circle membership to every recipient's instance; `ActivityPub.Federator.Transformer.preserve_privacy_of_outgoing/3` narrows `bcc` to each target instance at delivery time.

Addressing them at all is what stops a circle-scoped post shipping with an empty audience, which `Bonfire.Federate.ActivityPub.BoundariesMRF` drops inside `ActivityPub.Object.insert` before any AP object is written.

Boundary-granted recipients are only those who are ALSO followers of the author: delivery stays gated on mentioned-or-following. See `external_recipients_for_object/3`.

Options:

  * `:cc` — extra AP ids to append to `cc` (e.g. FEP-044f quote authorisation)
  * `:verb` — what is being published. For an edit (`:edit`, `:update`) the remote followers of the group the object is in are added to `bcc`, so the edit reaches them directly as well as through the group's `Announce` of it (see `maybe_put_group_followers_bcc/2`). Every publisher that builds its recipients here gets that by passing its verb.

# `external_recipients_for_object`

Remote actors who should receive `object`, according to boundaries.

Takes a character and an object pointer rather than AP activity data, so it can also be called while PREPARING an activity for publication, before any AP object exists for it. `external_followers_for_activity/3` is the delivery-time wrapper that resolves an AP activity to its pointer and delegates here.

Candidates are the author's remote followers, narrowed to those actually granted `:see` and `:read`. Grantees who do not follow the author are deliberately NOT included: delivery stays gated on mentioned-or-following.

Options:

  * `:exclude_ids` — pointer ids already addressed elsewhere, skipped to avoid redundant delivery

# `federated_object_id`

The AP id other servers know `object` (a pointable, or its id) by, for referring to it in an outgoing activity: the id of its stored AP object (what its `Create` carried, or the id of the remote object it came from), else its canonical URL.

Use it rather than `Bonfire.Common.URIs.canonical_url/1` there: that one prefers a saved original URL (eg. an imported post's address on the site it came from), which other servers never saw as the object's id. Costs one cached AP object lookup.

# `fetch_pointer_for_ap_id`

# `format_actor`

# `get_actor_by_ap_id`

# `get_actor_username`

# `get_author`

# `get_by_url_ap_id_or_username`

# `get_character`

# `get_character_by_ap_id`

# `get_character_by_ap_id!`

without :ok / :error tuple

# `get_character_by_id`

# `get_character_by_username`

# `get_context_ap_id`

# `get_creator_ap_id`

# `get_different_creator_ap_id`

# `get_followers`

# `get_followers`

# `get_local_actor_by_ap_id`

# `get_local_character_by_ap_id`

# `get_object_ap_id`

The ActivityPub id of a Bonfire object or character, even once the AP lib's row for a remote one was pruned (`ActivityPub.Pruner`).

Tries, in order: its row in the AP lib (`pointer_id`), its loaded `peered` canonical URI (a remote object's AP id, which Bonfire keeps), its AP actor (only for a character: a local one has no row until it federates), then its `Peered` row looked up. Pass it loaded, with `peered` preloaded where the caller has it: then a pruned remote object costs no more queries than a held one.

Returns the id, or `{:error, _}` when there is none (eg. a local post that never federated). Limitations: a remote object whose AP id differs from its canonical URI (none known) gets the URI. Only what is loaded and present counts as known (a loaded `Character`, a loaded `Peered`): a `nil` or missing field can come from a struct that was never preloaded, so when the AP row misses, whether it is a character and its `Peered` URI are each looked up (an `exists?` query and a `Peered` query), unless loaded.

# `get_object_ap_id!`

# `get_object_or_actor_by_ap_id!`

# `get_or_create_placeholder`

A placeholder for a remote object we know of by its URL but couldn't fetch, so the replies to it can be threaded under its id rather than each start a thread of their own: a plain pointer (of the generic `APActivity` type, the real one not being known), soft-deleted like a deleted reply so nothing lists it, and found by its URL through `Peered`. The object takes its place under the same id when it arrives (`Incoming`).

`Peered` is what tells it from a deleted object, which loses its `Peered` (`Bonfire.Social.Objects.delete/2`). Nothing is made for a local URL: we hold all of ours.

# `get_or_create_service_character`

# `get_or_fetch_and_create_by_uri`

# `get_or_fetch_and_create_by_username`

# `get_or_fetch_character_by_ap_id`

# `get_or_fetch_pointable_by_ap_id`

# `get_pointable_by_peered_ap_id`

# `get_pointer_id_by_ap_id`

The Bonfire id of what an AP id stands for: an object, a local actor, or an object whose AP row was pruned (found through `pointer_id_from_ap_object/1`). Returns `nil` when there is none.

Limitations: a pruned object is found only if Bonfire holds it with a `Peered` canonical URI.

# `group_announce_target`

Where an activity about `object` would be announced: the group we host that it is in, and whether the object is public, as `announce_by_group/2` needs them. `nil` when the object is in no group we host.

A group announces an activity when it wraps it in its own `Announce` and sends that to its followers. They hear of what happens in it through the group, not through whoever acted: a moderator closing a thread, an author editing or deleting their post. Lemmy announces every activity in a community it hosts this way (`send_activity_in_community`). Not for a `Create`, which the group's auto-boost already announces, and never for a group we only mirror, which would be announcing on its origin's behalf.

Found apart from announcing so a caller can look BEFORE the activity is applied, which can take the object away (a deletion) and with it the way to find its group, and announce only once the activity has been accepted. `Outgoing` and `Incoming` do this for whichever type of object, from `group_announce_target_of_activity/1`, or from this function when the object is about to go.

# `group_announce_target_of_activity`

Where the group an `activity` is about would announce it, or `nil` when it is not one a group announces, or it is about nothing in a group we host.

Read from the AP activity alone, so the same answer comes whichever way it went: what the activity names as its `target` (a ban names the group), else its `object` (a post; for an `Undo`, the activity it undoes and so what that one is about). Works for any type of object, so no type's module has to know about it.

Called BEFORE the activity is applied by whatever receives it: a deletion takes the object, and with it the way to find its group.

# `id_or_object_id`

# `ids_or_object_ids`

# `incoming_actor_data`

The actor data (a map) of an incoming activity's author: embedded in the activity, or from the cache by its id. `nil` if neither.

# `incoming_boundary_circles`

# `incoming_circles_by_url`

The audience URLs of an incoming object we have a circle for, each to that circle: Public to `:local`, and the author's own followers and following collections to the `:followers` and `:followed` stereotypes (which `Bonfire.Boundaries.Circles.resolve_id/2` resolves to the author's own circle).

# `is_follow?`

# `is_local?`

# `is_local_collection?`

# `is_local_collection_or_built_in?`

# `is_public?`

# `is_public?`

# `local_actor_ids`

# `local_actor_ids_to_forward_to`

The ids of the local users whose followers get a reply to the post `post_id` forwarded to them: the creators of the post and of its ancestors, and whoever boosted or quoted the post. Each once, in no particular order.

One query, of each context's own: the thread's (`Threads.query_creator_ids_in_reply_path/1`), the boosts' and the quotes', with who is local as a join (no `Peered` row).

# `local_group_audiences`

The LOCAL groups or topics an incoming object says it belongs to, in the order it named them.

Only for ones we HOST, where this is the whole signal. For a group we FOLLOW, belonging comes from that group's own `Announce`, and it must keep coming from there: a remote naming someone else's group proves nothing. Here the group is ours, so the claim is addressed to the one authority that can settle it, and settling it is what our `Announce` then publishes.

`audience` is read first because FEP-1b12 marks belonging with it, then `to` and `cc`, which is where Lemmy reads addressing and where our own outgoing posts also name the group. Both the object and the activity are searched, since Friendica puts `audience` only on the `Create` while Lemmy puts it on both.

Returns a LIST because `audience` may name several: a post can belong to more than one taxonomy, each announcing it to its own followers.

A REPLY that names nothing falls back to the group of the thread it is answering. That is the only route a microblog reply has, since Mastodon, Akkoma, GoToSocial and the Misskey family send `Create{Note}` with no `audience` at all, and it is the same rule our own replies follow outgoing. Only consulted when the addressing named nothing, so the threadiverse case (where the group IS named) costs no extra lookup.

# `local_subject?`

Returns `true` only when the subject is definitely local.
Unlike `is_local?/2`, this never defaults to `true` for unknown subjects — safe for
allowlist checks where a false positive would bypass federation restrictions.

# `log`

# `maybe_add_aliases`

# `maybe_attach_property_value`

# `maybe_create_banner_object`

# `maybe_create_icon_object`

# `maybe_create_image_object`

# `maybe_determine_audience`

# `maybe_format_image_object_from_path`

# `maybe_object_group_followers_ap_ids`

The AP ids of the remote followers of the group an object is in, who may see it. `[]` when the object is in no group, or in one hosted elsewhere (that instance announces to its own followers).

A server that follows the group and not the author knows a post only through the group's `Announce`. Mastodon deletes a status only on a `Delete` from the account that wrote it, so the author's `Delete` has to be delivered to those servers as well, as a recipient that is not shown (`bcc`).

# `maybe_pointer_for_ap_id`

# `maybe_save_remote_privacy_flags`

Maps a remote actor's `discoverable` and `indexable` properties onto the same user settings
that local signup writes, and returns the updated user.

Absent properties leave the corresponding setting untouched, so a server that doesn't send them
gets the local defaults rather than an opt-out it never asked for.

# `mirrored_group`

Our mirror of a remote group, given its ap_id, or nil. Only one we already hold, since this is called with ids that arrive in deliveries, and looking one up must never make us fetch an actor someone named.

For the group that RELAYED an activity (FEP-1b12): its `Announce` shows it accepted the post, which is what makes the post published in our mirror of it, where merely being named in `audience` proves nothing (see `local_group_audiences/2`).

# `moderators_collection_ap_id`

The id of a group's moderators collection, or nil when the group does not publish who moderates it: only a group whose own visibility already shows them (the About tab lists moderators to anyone who can see the group) declares it, so the wire never says more than the web does. Read both by the actor's `attributedTo` and by the `Add`/`Remove` sent when its moderators change, so neither names a moderator the other withholds.

# `moderators_if_service_character`

The users who can moderate the instance (everyone who holds `:mediate` for it, admins included, as for reports: `Bonfire.Me.Users.list_instance_wide/2`, with their character loaded) when the instance's federation bot is among `recipients` (characters or ids), else `[]`.

A message to the bot is for the people behind it. They are named as recipients, as users: addressing the staff circles would let them read it but notify nobody (only user ids in `to_circles` are notified). Not to be added to the message's tags where the sender could see them.

# `object_implied_actor_ids`

Returns AP IDs of actors/objects implied by the `object` (and `target`) field of an
activity, for activity types where the relevant party is NOT addressed via `to`/`cc`/`bcc`.

These are the entities whose per-actor blocks/allowlists should be consulted, even though
they don't appear in the addressing fields.

| Type | Relevant party | Source field |
|------|---------------|-------------|
| Follow | the followed actor | `object` |
| Block | the blocked actor | `object` |
| Like/Dislike/EmojiReact/Announce | author of the liked/boosted content | `object.attributedTo` |
| Undo | same as wrapped activity | recursive on `object` |
| Accept/Reject/TentativeAccept/TentativeReject | actor of the wrapped activity | `object.actor` |
| Add/Remove | the target collection (audience, not author) | `target` |

# `objects_for_actors`

Batch-fetch the `ActivityPub.Object`s (with `:pointer`) for a set of actors as a `%{ap_id => object}`
map, so multiple `local_actor_ids/2` calls (e.g. authors + recipients) can share **one** query.

# `placeholder_id`

The id of the placeholder for `url` (see `get_or_create_placeholder/1`), if there is one.

# `pointer_id_from_ap_object`

Finds the id of the Bonfire object that an ActivityPub object stands for, from the AP object struct or its URI, even if the AP object has been pruned from the cache. Returns `nil` when there is none.

Tries, in order:
- the `pointer` field
- the `pointer_id` field
- the `id` of a struct that is not itself an AP object (a Bonfire one)
- `data["id"]`, through the `Peered` lookup of its URI
- a bare URI, through the same lookup

## Examples

When a `Peered` record exists for the URI (these need that record, so they are not run as doctests):

    pointer_id_from_ap_object("https://remote.example/objects/123")
    # => "01FXYZ123ABC"

    pointer_id_from_ap_object(%{data: %{"id" => "https://remote.example/objects/123"}})
    # => "01FXYZ123ABC"

    iex> pointer_id_from_ap_object(%{pointer_id: "01FXYZ123ABC"})
    "01FXYZ123ABC"

    iex> pointer_id_from_ap_object(%{})
    nil

# `pointer_id_from_url`

# `pointers_for_ap_ids`

Batch-resolve a list of AP IDs to `{ap_id, pointer | pointer_id | character}` tuples in a single
query (instead of one `get_cached` + `:pointer` preload per actor), to avoid n+1 when checking a
whole recipient/author set. Pass a pre-fetched `objects_by_ap_id` map (from `objects_for_actors/1`)
to reuse one query across calls. Misses (e.g. local actors with no `ActivityPub.Object`) fall back
to the per-id `maybe_pointer_for_ap_id/1`.

# `preload_peered`

# `public_in_cc_only?`

Whether an incoming object names the public collection only in `cc` (or `bto`/`bcc`), never in `to`: what Mastodon sends for an "unlisted" post, readable by anyone but kept out of public timelines.

# `public_uri`

# `public_uris`

# `publish_moderator_delete`

Publishes a moderator REMOVING an object from the group it was posted in: a `Delete` of it by the moderator, with the reason as `summary` (`Bonfire.Social.Moderations.summary/2`, which falls back to `hide`'s default when none is given) and the group as `audience`, relayed by the group.

The threadiverse's mod "remove", which Lemmy applies as taking the post out of the community. The object is NOT deleted here (`keep_object: true`): it was removed from the group, and stays on its author's profile.

# `put_addressing`

Same as `put_addressing/5`, for a caller that already has the recipients.

Publishers that build their object from `mentions` (posts, polls) have to call `determine_recipients/4` first anyway, and it does real work (resolving tags to actors, and querying boundary-granted recipients) so they pass what they got rather than having it computed twice.

# `put_addressing`

Puts addressing onto outgoing activity params, on the activity AND its object.

Every addressing field belongs in both places, and each publisher used to assemble them by hand, so adding one meant editing every caller — and missing one meant a whole object type federating wrong. `audience` was exactly that: easy to add for posts and forget for polls and media, where a link post is the single most common thing the threadiverse federates.

Takes what `determine_recipients/4` returned, which the caller usually needs anyway for `mentions` while building the object.

# `recipients_boundary_circles`

The boundary and `to_circles` for an incoming object: its recipients, plus its `interactionPolicy` as per-verb grants and denials (`{circle, verbs: [verb: true | false]}`, see `ap_incoming_interaction_policy_to_verb_grants/2`). Pass the `object` when it isn't embedded in the activity, so its own addressing counts too (eg. Friendica addresses only the object to the author's followers).

# `remotely_reachable?`

Whether another server can reach this object, which is what makes interacting with it from there possible at all: false for a local character whose boundaries deny the `activity_pub` circle (eg. a non-federated group), true for anything remote.

Takes an id as well as a struct, loading it with its locality. Meant for the cold path of a logged-out visitor's Join or Follow, whose buttons hold only an id, so the load happens there rather than on every page.

# `resolve_uri`

Resolve a URI, @handle, or bare domain to an actor or instance circle without adding it anywhere.

Bare domains and instance-level URLs resolve to an instance circle via `Instances`.
Actor URLs and webfinger handles are fetched remotely.

Pass the circle the result will be added to as `opts[:circle]`. When it is an allowlist or blocklist circle, allowlist checks are bypassed, so an actor can be resolved in allowlist-only mode in order to be allowed (or blocked). For any other circle, or none, resolving respects the allowlist.

Returns `{:ok, subject}`.

# `return_pointable`

# `return_pointer`

# `rewrite_actor_type`

The AS2 type to handle an incoming actor as, which is usually just the type it declared.

Some implementations federate a group as a bot account, so the document says `Service` while the thing is really a forum. Nothing in the document distinguishes those from an ordinary bot, so an instance admin can allowlist the actors to treat differently, keyed by `{declared type, local type}`:

    config :bonfire_federate_activitypub, :rewrite_actor_types, [
      {{"Service", "Group"}, ["fedigroups.social", "https://example.org/users/just_this_one"]}
    ]

An entry is either a host (matching every actor on that instance) or a full actor URI (matching only that actor). Only local handling changes: the stored AP object keeps the type the remote sent, as our record of what was actually received.

## Configuring it

Type names are strings on both sides of the pair, matching the AS2 type verbatim.

The default (declared in `Bonfire.Federate.ActivityPub.RuntimeConfig`) covers the one case known in the wild: FediGroups-style bots on `fedigroups.social`, which federate as `Service` while really being forums. Shipping a default means this works out of the box rather than needing an obscure config key.

Operators can override per type pair via env, `AP_REWRITE_ACTOR_TYPES_<DECLARED>_<LOCAL>`, comma-separated:

    AP_REWRITE_ACTOR_TYPES_SERVICE_GROUP=fedigroups.social,https://example.org/users/just_this_one

Overrides are PER PAIR, not wholesale: setting `…_APPLICATION_GROUP` leaves the `Service`→`Group` default alone, and only `…_SERVICE_GROUP` can change that one. Set a pair to `none` to drop it, which is how to opt out of the shipped default.

⚠️ There is no in-place conversion: an actor already ingested as a User before its host was allowlisted stays a User.

# `service_character_among?`

Whether one of the instance's bots (the current one or an earlier one, see `service_character_ids/0`) is among `recipients` (characters or ids; anything else, such as a `{circle, verbs: …}` entry, is skipped).

# `service_character_bio`

# `service_character_id`

The id of the instance bot, which signs our fetches: `config :bonfire_federate_activitypub, :service_character_id`, else `1NSTANCEB0TACT0RSACTS4M0DS`.

An admin replaces the bot by setting a new id (a UID) and handle (`service_character_username/0`), eg. when servers that keep the first key they fetched for an actor (GoToSocial) hold an old key of it: a new bot is an actor they have never seen, so they fetch its key. The bot is made on first use. Earlier bots stay accounts of ours, recognised through `service_character_ids/0`. An id that is not a UID is ignored, with an error logged.

# `service_character_ids`

The ids of every bot of ours, the current one and earlier ones, as listed in `config :bonfire_federate_activitypub, :service_character_ids` (an admin who replaces the bot adds the new id there). For the places that must recognise any bot, eg. to keep it out of user lists, or to give it a username-based actor URL (`Bonfire.Common.URIs`), where `service_character_id/0` is only the current one.

# `service_character_name`

# `service_character_username`

The handle of the instance bot: `config :bonfire_federate_activitypub, :service_character_username`, else `Instance Bot`. Used when the bot is made, so changing it alone renames nothing: set a new `service_character_id/0` with it.

# `set_list_follow_opts`

# `the_ap_id`

# `thread_opener_id`

The local id of the post that opens the thread an incoming object's `context` names, if we hold it: as the context's collection gave it when it was fetched for this object (`ActivityPub.Federator.Fetcher.context_opener/1`), or the context itself when it is a post, as with Lemmy.

Limitations: an opener whose AP row was pruned is found only if we hold it with a `Peered` canonical URI (`pointer_id_from_ap_object/1`); nil otherwise.

# `undone_pointable`

The liked or boosted object an incoming `Undo` names by its AP id: from the AP lib's row, else (once `ActivityPub.Pruner` deleted it) through the `Peered` row of our own copy.

Limitations: `verb` is only used for the boundary check on the AP-row path, the `Peered` path loads without one (an `Undo` only takes back an edge that exists); returns `{:error, :not_found}` for an object we hold no copy of.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
