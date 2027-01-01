# `Bonfire.Gatherings.RSVPs`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/contexts/rsvps.ex#L1)

Answering an event (going, interested, not going): one answer per person and event, which a new answer replaces. The answers (`Bonfire.Gatherings.RSVP.Going`, `Interested` and `NotGoing`) are each an `Edge` from the person to the event, with the answer's own table id, and at most one per person and event (a unique index across the three). They are seen only by the person who gave them (the `mentions` boundary, as a like is), so the organiser's list reads them without a boundary check.

# `accept_request`

Accepts someone's request to attend the event, as its organiser (or someone who may moderate it): records the person as going on their behalf (`answer_for/5`) and takes the request away, and for a person elsewhere sends the `Accept` of their `Join`. Returns `{:ok, answer}`.

`request_or_id` is a request to join; `:not_for_events` is returned for any other, which belongs to whatever else asks (a group's join request), so a caller that handles every kind of request can hand it on.

# `answer`

Records the person's answer to the event, in place of any earlier one.

Refused (`{:error, message}`) if the person cannot read the event, or may not `:join` it, whether it is hosted here or elsewhere (its membership grants that: `open` to everyone, `local:members` to people of this instance; for an event hosted elsewhere only when its host takes answers over ActivityPub). Answering the same again changes nothing; a different answer deletes the earlier edge and its activity, and inserts the new one, in one transaction. The event's creator is notified of the answer, unless they gave it.

The answer to an event hosted elsewhere is sent to its organiser alone (see `Bonfire.Gatherings.RSVPs.Federation`), once it is stored. The answer to an event hosted here is not federated.

An event hosted here that people ask to attend (its membership grants `:request` and not `:join`) takes going as a request to the organiser, who accepts or declines it (`accept_request/3`, `decline_request/3`); the answer is recorded when they accept. Interested and not going need no approval, so they are recorded at once, and take away a request still pending.

Returns `{:ok, answer}`, the answer's struct with its `edge`: the same whether the answer is new, or already given. Returns `{:ok, :requested}` when going was sent as a request to attend, which is also the answer when it was already pending.

Once the event has ended (`Bonfire.Gatherings.Events.ended?/2`), no answer is given, changed or withdrawn: `{:error, :event_ended}`. Its `time_span` is read from the database here (one query), whatever the event passed in has loaded, as that may be from before it ended or was moved. `answer_for/5`, the organiser's decision, is not limited by this.

# `answer_for`

Records the person's answer to the event on their behalf, as the organiser's decision (accepting someone's request to attend is one). Only someone who may moderate the event (its creator, or one the boundary lets `:mediate`) may; anyone else gets an error. The person's pending request to attend, if any, goes, as this answers it.

Not federated, and `:join` is not asked of the person, as the organiser decided. Returns what `answer/4` does for an answer given.

# `counts`

How many are going and how many are interested, as `%{going: n, interested: n}`: one query on the edge totals. Not going has no count.

Given a list of events, answers a map of their ids to such counts, still in one query.

# `decline_request`

Declines someone's request to attend the event, as its organiser (or someone who may moderate it): it is marked ignored, and they may ask again. Someone here is told nothing; someone elsewhere gets a `Reject` of their `Join`. Returns `:not_for_events` for any request that is not to attend an event.

# `grants_invitation?`

Whether an invitation from the person to the event grants the invitee access (the event is hosted here, only invited people may attend it, and the person may invite), as opposed to being a nudge.

# `invite`

Invites the person to the event, as `inviter`, and tells them. Returns `{:ok, invited}` (an `Invited` with its `edge`: the invited person is the edge's subject, and the inviter the subject of its activity), or `{:ok, answer}` with their answer when they have answered already, in which case nothing is done. Inviting again is the same one invitation.

The inviter must be able to read the event, hold `:invite` on it (`Bonfire.Gatherings.WhoCanInvite` says who does; its creator always does), and not be the invitee. Then it depends on the event:
  * An event hosted here that only invited people may attend (membership `invite_only`): the invitee is granted `:see`, `:read` and `:join` on the event's own ACL, and `:invite` too as the event's `Bonfire.Gatherings.WhoCanInvite` level says: not at all for `organisers`, only when the inviter is the organiser or holds `:administer` or `:mediate` on the event for `one_level`, always for `chain` and `anyone_who_can_see`.
  * Any other event: a nudge. It is recorded and told, and nothing is granted, as the invitee could read and answer already. Someone who cannot read the event is refused (an error naming them), as there is nothing to nudge them to.

The person's answer replaces the invitation. It is not counted. A new invitation to someone on another instance is sent on, once stored (`Bonfire.Gatherings.RSVPs.Federation`, verb `:invite`), or as a direct message with a link if their software doesn't read that (`Bonfire.Invite.Links.Invitations`, where `with_signup: true` lets them sign up here with it), unless `skip_federation: true`; one to a person here is not.

Once the event has ended (`Bonfire.Gatherings.Events.ended?/2`), nobody is invited: `{:error, :event_ended}`, and nothing is stored, told or sent.

# `invited_or_answered?`

Whether the person has been invited to the event, or has answered it (which replaces the invitation).

# `list_for_organiser`

Every answer to the event, as `{:ok, [%{answer: answer, person: user}]}`, for the event's creator (the organiser) only; anyone else gets an error. Read without a boundary check, since the answers are seen only by those who gave them.

# `list_invited_for_organiser`

The people invited to the event who haven't answered yet, as `{:ok, people}`, for the event's creator (the organiser) only; anyone else gets an error.

# `list_requests_for_organiser`

The pending requests to attend the event, as `{:ok, [%{request: request, person: user}]}`, for its organiser (or someone who may moderate it) only; anyone else gets an error.

# `my_answer`

The person's answer to the event: `:going`, `:interested`, `:not_going`, or nil.

# `my_answers`

The person's answers to many events (or their ids) in one query, as `%{event_id => :going | :interested | :not_going}`. Events they have not answered are left out; no person, or no events, is `%{}` with no query.

# `possible_answers`

The schemas an edge between a person and an event can have (the answers, and the invitation): at most one of them per person and event.

# `record_invitation`

Records an invitation that came from elsewhere (an `Invite` already received, by `Bonfire.Gatherings.RSVPs.Federation`) for one of our people, as `invite/4` does, with nothing federated. Returns what `invite/4` does.

An invitation to an event hosted here is taken only from someone who may invite to it (else `{:error, :may_not_invite}`). For one hosted elsewhere, its host decides who may invite, so `:invite` is not required of the inviter here. It lets the invitee see, read and join the event here only when it comes from the event's organiser, and never invite others to it, as only its host offers invitations; from anyone else it is a nudge, which grants nothing and is refused if the invitee cannot already see the event.

Not for invitations made here: use `invite/4`.

# `remove`

Takes the person's answer to the event back, so they have none (which is not the same as "not going"), and the organiser's notification of it goes too. Returns `{:ok, answer}` with the answer that was removed, or `{:ok, nil}` when there was none.

Only the person's own answer is touched, so no boundary is checked. Nothing is federated: this is for an answer that was itself received over ActivityPub, being withdrawn. `{:error, :event_ended}` once the event has ended (going by the `time_span` in the database, read here), as the answer stays as history.

# `requested?`

Whether the person has a request to attend the event that is waiting for the organiser.

# `requested_ids`

The events (of those given, or their ids) the person has a request to attend waiting for the organiser, as a `MapSet` of their ids, in one query. No person, or no events, is an empty set with no query.

# `settle_remote_request`

Settles the person's request to attend an event hosted elsewhere with its host's answer, and tells their open pages. Accepted, a pending request goes, they are recorded as going, and are notified of it. Refused, a pending request goes, and so does a going recorded by an earlier acceptance. Nothing is federated back. Returns `{:ok, :skipped}` when there was nothing to settle.

No permission is checked: only for an answer already known to come from the event's host (`Bonfire.Gatherings.RSVPs.Federation`). For an event hosted here, the organiser decides with `accept_request/3` and `decline_request/3`.

# `withdraw_request`

Takes back the person's pending request to attend an event hosted elsewhere: the request goes, and the `Join` sent for it is withdrawn from the event's host (`Bonfire.Gatherings.RSVPs.Federation`), unless `skip_federation: true`. Their recorded answer, if any, stays. Returns `{:ok, :withdrawn}`, or `{:ok, nil}` when nothing was pending.

Only the person's own request is touched, so no boundary is checked. For an event hosted here, nothing was sent, so pass `skip_federation: true` (as when someone elsewhere undoes their `Join`); the organiser declines a request with `decline_request/3` instead. `{:error, :event_ended}` once the event has ended, going by the `time_span` in the database. Costs two queries when nothing is pending.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
