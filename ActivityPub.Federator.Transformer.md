# `ActivityPub.Federator.Transformer`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/transformer.ex#L1)

This module normalises outgoing data to conform with AS2/AP specs
and handles incoming objects and activities

# `add_emoji_tags`

# `drop_stale_signatures`

`fixed`, a copy we changed of `original`, without the `proof` and `signature` of `original` when the change touched anything they cover.

A proof or LD signature covers the exact bytes its signer produced, so on a copy we normalised it would no longer verify, and a broken one is refused where an absent one is accepted. A document left alone keeps them. Verification has already run on the document as received.

# `fix_actor`

Sets `actor` to the one author of the object we can vouch for, and keeps `attributedTo` as it was sent (copying `actor` into it when it is missing).

The vouched author is `opts[:signed_by]` when the object names them (as `actor` or in `attributedTo`), else the first it names on the host of its `id`, and is moved to the front of an `attributedTo` list. With none, `actor` is the sent `actor` or first entry, for origin containment to refuse as it would.

Only `actor` is checked: the other `attributedTo` entries may name anyone, from any server, so must not be shown as authors on their word alone.

# `fix_addressing`

# `fix_attachments`

# `fix_context`

# `fix_emoji`

# `fix_in_reply_to`

# `fix_language_maps`

Derives each natural-language property from its AS2 language map (`nameMap` -> `name`, `contentMap` -> `content`, and so on), throughout the document.

A sender may provide only the map, so without this every consumer would have to know both shapes: a cuisine.social recipe titles itself with `nameMap` and gives each of its ingredients one too. The maps are kept alongside, so nothing is lost.

`content` and `summary` are markup, so a multi-language map keeps every translation in its own `lang`-tagged block, replacing the single-language `content` a sender may also have sent (Mastodon sends both). Other properties are not markup, where those blocks would land inside a heading or a label, so a multi-language map contributes one translation, unwrapped, and never displaces what the sender sent.

# `fix_object`

Modifies an incoming AP object (in mastodon or other apps' flexible formats) to our internal simplified AP format.

# `fix_openness`

Fills in Mobilizon's `mz:openness` from AS2's `manuallyApprovesFollowers` when an actor states only the latter, so consumers read ONE field without losing detail.

Both answer "may anyone in, or does someone approve?", in different vocabularies and about different acts: AS2 says it of FOLLOWING, Mobilizon of JOINING, a distinction only groups with real membership can draw. `openness` is the richer of the two (`open` / `moderated` / `invite_only`, where a boolean can only say "approval or not"), so the boolean fills it in rather than flattening it, as an invite-only group must not arrive looking like a request-to-join one. An actor that states `openness` keeps it untouched.

# `fix_other_object`

# `fix_quote`

# `fix_replies`

# `fix_summary`

# `fix_tag`

# `fix_url`

# `format_input`

# `handle_each_object`

Handles an activity whose `object` is an ARRAY, by treating it as one activity per element.

AS2 allows an array `object` on any activity, and the fan-out is the same every time, so it is written once here instead of per type. It also serves activities we produce locally (C2S clients may post one activity naming several objects), since those reach the same `handle_incoming/2`.

**Opt in per activity type, deliberately: for some types a list is ONE activity ABOUT several objects, not several activities.** `Flag` is the standing example — Mastodon reports an account together with the offending statuses in a single report, and fanning that out would turn one report into several, each losing the others as context. So a clause calls this when per-element semantics hold, rather than a generic clause claiming every list.

Each element needs its own activity id: a batch arrives under ONE outer `id`, and reusing it makes every element after the first a duplicate of the first. The suffix is derived from the element's own id, so a redelivery derives the same ids rather than positional ones.

One bad element does not discard the rest: what arrived is kept and what failed is logged. A batch where nothing could be handled is still an error.

# `handle_incoming`

Handles incoming data, inserts it into the database and triggers side effects if the data is a supported activity type.

# `maybe_handle_other_activity`

# `maybe_invalidate_reply_to_cache`

# `original_object`

What an `Announce` announces, as it reached us, when we hold it with its original (`data_received`, kept when its proof or LD signature held): an activity (a group relaying it) or an object (a boost of a post). `nil` for anything else. Looked up once, for `with_original_object/2` to apply for each inbox.

# `prepare_outgoing`

Translates an Entity to an AP compatible format

# `preserve_privacy_of_outgoing`

# `relayed_activity_trust`

How far to trust an activity handed to us by a relay (FEP-1b12), set with `config :activity_pub, :incoming_signatures, relayed: :trust | :verify` (formerly `config :activity_pub, :relayed_activity_trust`, still read when that is unset).

Lemmy, PieFed and NodeBB do NOT sign relayed activities (verified against real captures), so this governs all threadiverse content rather than some edge case.

`:trust` (the default) takes the relayed copy at face value. This is 1b12 as designed, and what those implementations do themselves: the relay IS the delivery, so it keeps working when the origin won't serve us or has since deleted the object. The cost is that following a group means trusting that group about third parties.

`:verify` refetches from the origin and stores that copy instead, refusing anything the origin says does not exist. A 404/410 is evidence against the relayed copy, and trusting it would let a forger guarantee acceptance by naming any nonexistent URL on the victim's host. An origin declining to answer us (401/403) is the one trusted failure, since it says nothing about whether the object exists.

**Neither mode applies when the relayed activity carries a signature that FAILS to verify.** Those bytes are never stored: a broken signature is evidence against them. But the activity is not dropped either, since refusing outright loses a post the origin may be glad to serve, and the likeliest cause is a relay that reserialised the document rather than an attack — our own normalising ingest would do the same if we forwarded. So that case always refetches from the origin, and refuses only if the origin cannot answer at all.

# `replies`

# `set_replies`

Serialized Mastodon-compatible `replies` collection.
Based on Mastodon's ActivityPub::NoteSerializer#replies.

# `take_emoji_tags`

# `with_original_object`

The original of what an `Announce` announces (see `original_object/1`) in place of the copy built from what we stored, so the author's proof or signature still verifies for whoever gets it: the same whether the `Announce` is delivered or served at its own URL. After the privacy step, which would otherwise edit it (`cc`, URLs), and before signing, so ours covers it. Not even `bto`/`bcc` are taken out: that is the emitting instance's job, and would break the author's proof.

# `with_original_object`

# `with_stored_signed_object`

A `Create` or `Update` of a local object, served, carrying the object as it is stored with our proof (`data_received`, see `IntegrityProofs.Outgoing.sign_stored/1`) in place of the copy built from `data`, so that what is fetched verifies. A local object stored without one (its actor had no key yet, or it was stored before this) is left as built.

Only for serving. Not for delivering, which edits each inbox's copy (file URLs, hidden recipients) after this and so must sign that copy itself: `with_original_object/1,2` runs there.

# `wrapped_relay_data`

Same as `wrapped_relay_data/1`, without the "is this a group relaying" test.

For SERVING: a request for the wrapped id has already said which shape it wants, so the only question left is whether one can be built.

# `wrapped_relay_data`

The FEP-1b12 serialisation of a group's `Announce`, or nil when there is none to build.

A group relay has to go out as BOTH shapes: Lemmy accepts only `Announce{Activity}` (its `Page` variant is marked send-only and errors on receipt), while Akkoma, Misskey, Sharkey, Iceshrimp and GoToSocial all drop `Announce{Create}` and take only the object form. Mastodon copes either way by re-fetching. That is what Lemmy and NodeBB independently settled on, per the SWICG Forums task force.

We STORE the object form, which is what every existing query expects: `Queries.by_object_id/2` matches `coalesce(data->'object'->>'id', data->>'object')`, so storing the wrapped shape instead would hide the announce from `get_existing_announce/2`, and `unannounce/2` needs that to build an `Undo`. The wrapped form is therefore derived here, once per publish rather than per recipient.

Only for `Create`: there is no object form of an `Announce{Like}` or `Announce{Delete}`, since announcing the liked object instead would say something else, so those have one shape and need no pair.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
