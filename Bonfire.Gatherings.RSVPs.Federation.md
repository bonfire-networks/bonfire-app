# `Bonfire.Gatherings.RSVPs.Federation`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/contexts/rsvp_federation.ex#L1)

Sends a local person's answer to an event hosted elsewhere, as the activity its host reads, to the event's organiser alone.

`Bonfire.Gatherings.RSVPs.answer/4` calls it with `federation_module: Bonfire.Gatherings.RSVPs.Federation`, for the answer's edge, the `:event` and the `:answer` (`:going`, `:interested` or `:not_going`). What goes out depends on how the event's host takes answers (its dialect, read from the event's own document and the host's cached software when the answer is sent):

- `join`: going is a `Join` of the event. Interested is a `TentativeAccept`, only to a host whose software is known to read one, and nothing to any other. Not going withdraws the earlier answer, and sends nothing when there is none.
- `accept`: going is an `Accept`, interested a `TentativeAccept`, not going a `Reject`, each of the event. A change first withdraws the earlier answer.
- `none`: nothing.

An earlier answer is withdrawn by a `Leave` when it was a `Join` and the host's software is known to read one, and by an `Undo` embedding it otherwise. The activity withdrawn is then deleted here, so each person has at most one live answer activity per event.

The software of a host is only read from what is already cached: nothing is fetched.

`Bonfire.Gatherings.RSVPs.invite/4` calls it with `federation_module: Bonfire.Gatherings.RSVPs.Federation` for a new invitation of a person elsewhere (also a nudge), with the `:event` and the `:invitee`. An `Invite` of the event goes from the inviter to the invitee alone, never to the inviter's followers.

It also receives the answers of people elsewhere to events hosted here (`ap_receive_activity/3`).

# `accept_requested_join`

The organiser of the event accepting the `Join` of a person elsewhere, whose request to attend they accepted: the `Accept` of the `Join` they sent, to the person alone. Nothing for one of ours, or one who never sent a `Join`.

# `ap_publish_activity`

Sends what the person did about the event. An answer: withdraws their earlier answer to the event if there is one, then sends the new one if the host reads it, and returns the last activity sent as `{:ok, activity}`, or `:ignore` when nothing went out. An invitation of a person elsewhere (`opts[:invitee]`): an `Invite` from the inviter to the invitee alone, with the event inside it (every invitee can see it).

# `ap_receive_activity`

Records a remote person's answer to an event hosted here, as theirs, through `Bonfire.Gatherings.RSVPs` (so the same checks, counts and notification to the organiser as a local answer, and nothing federated back):

- `Join` and `Accept` are going, `TentativeAccept` interested, `Reject` not going, each replacing their earlier answer.
- `Leave`, and an `Undo` of what was going, interested or not going, remove the answer, but only when it is still the one that was undone, so a late `Undo` of an earlier answer does not take back a newer one.
- A `Join` of an event anyone may join is answered at once with an `Accept` from the organiser to the joiner alone. One of an event people ask to attend becomes a request to its organiser, and is answered with the `Accept` (`accept_requested_join/2`) when they accept it. One of an event that does not take the person's answers is ignored.

An answer to an event hosted elsewhere is ignored, and so is an `Undo` of anything that is not an answer to an event, which is left to whatever else handles it.

# `dialect`

How the host of the event takes answers, from the event's document and its host's software: `none` (not over ActivityPub), `join` (a `Join`) or `accept` (an `Accept` of the event).

# `federation_module`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
