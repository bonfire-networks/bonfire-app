# `Bonfire.Gatherings.RSVPs.Federation`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/contexts/rsvp_federation.ex#L1)

Sends a local person's answer to an event hosted elsewhere, as the activity its host reads, to the event's organiser alone.

`Bonfire.Gatherings.RSVPs.answer/4` calls it with `federation_module: Bonfire.Gatherings.RSVPs.Federation`, for the answer's edge, the `:event` and the `:answer` (`:going`, `:interested` or `:not_going`). What goes out depends on how the event's host takes answers (its dialect, read from the event's own document and the host's cached software when the answer is sent):

- `join`: going is a `Join` of the event. Interested is a `TentativeAccept`, only to a host whose software is known to read one, and nothing to any other. Not going withdraws the earlier answer, and sends nothing when there is none.
- `accept`: going is an `Accept`, interested a `TentativeAccept`, not going a `Reject`, each of the event. A change first withdraws the earlier answer.
- `none`: nothing.

An earlier answer is withdrawn by a `Leave` when it was a `Join` and the host's software is known to read one, and by an `Undo` embedding it otherwise. The activity withdrawn is then deleted here, so each person has at most one live answer activity per event.

The software of a host is what is cached of it, else its nodeinfo is fetched once (`ActivityPub.Instances.software/2`) while the answer is being sent. A host whose nodeinfo can't be read is taken to run nothing known, so it is sent a `Join` and an `Undo`.

`Bonfire.Gatherings.RSVPs.invite/4` calls it with `federation_module: Bonfire.Gatherings.RSVPs.Federation` for a new invitation of a person elsewhere (also a nudge), with the `:event` and the `:invitee`. An `Invite` of the event goes from the inviter to the invitee alone, never to the inviter's followers.

It also receives the answers of people elsewhere to events hosted here, and invitations from elsewhere to our people (`ap_receive_activity/3`).

# `accept_requested_join`

The organiser of the event accepting the `Join` of a person elsewhere, whose request to attend they accepted: the `Accept` of the `Join` they sent, to the person alone. Nothing for one of ours, or one who never sent a `Join`.

# `ap_publish_activity`

Sends what the person did about the event. An answer: withdraws their earlier answer to the event if there is one, then sends the new one if the host reads it, and returns the last activity sent as `{:ok, activity}`, or `:ignore` when nothing went out. An invitation of a person elsewhere (`opts[:invitee]`): an `Invite` from the inviter to the invitee alone, with the event inside it (every invitee can see it).

# `ap_receive_activity`

Records a remote person's answer to an event hosted here, as theirs, through `Bonfire.Gatherings.RSVPs` (so the same checks, counts and notification to the organiser as a local answer, and nothing federated back):

- `Join` and `Accept` are going, `TentativeAccept` interested, `Reject` not going, each replacing their earlier answer.
- An `Accept`, `TentativeAccept` or `Reject` (or an `Undo` of one) may name an `Invite` we sent instead of the event, and is taken only from someone it was addressed to.
- `Leave`, and an `Undo` of what was going, interested or not going, remove the answer, but only when it is still the one that was undone, so a late `Undo` of an earlier answer does not take back a newer one. An `Undo` of a `Join` still waiting for the organiser takes the request back; a `Leave` does not.
- A `Join` of an event anyone may join is answered at once with an `Accept` from the organiser to the joiner alone. One of an event people ask to attend becomes a request to its organiser, and is answered with the `Accept` (`accept_requested_join/2`) when they accept it. One of an event that does not take the person's answers is ignored.

An answer to an event hosted elsewhere is ignored, and so is an `Undo` of anything that is not an answer to an event, which is left to whatever else handles it.

Once our event has ended, nothing is recorded or taken back. A `Join`, or a `Leave` or `Undo` of one, is answered with a `Reject` of the `Join`, so the other server settles; the other answers, which have no `Join` to reject, are ignored.

The exception is an `Accept` or `Reject` of a `Join` we sent: the host's answer to one of our people's request to attend (`Bonfire.Gatherings.RSVPs.settle_remote_request/3`). It is taken only from an organiser of the event (`Bonfire.Gatherings.Events.remote_organisers/1`), and anyone else's is cancelled. A `Join` that is not one we sent, or that was withdrawn since, is ignored.

# `dialect`

How the host of the event takes answers, from the event's document and its host's software: `none` (not over ActivityPub), `join` (a `Join`) or `accept` (an `Accept` of the event).

# `federation_module`

# `reject_requested_join`

Answers the `Join` a person elsewhere sent for the event with a `Reject` from the organiser to them alone, once their request to attend is declined, so their server stops showing it as waiting. Nothing for someone of ours, or without such a `Join`. Accepting the same request later sends an `Accept`, which a server that dropped the request may ignore.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
