# `Bonfire.Federate.ActivityPub.Testing.Interop.Events`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/testing/interop_events.ex#L3)

Event and RSVP interop probes, on top of `Bonfire.Federate.ActivityPub.Testing.Interop`: small clients that act as a person on a Mobilizon, Friendica or Gancio server, and the probes of our side.

A client is made from `LIVE_TEST_<SERVER>_URL`, `LIVE_TEST_<SERVER>_USER` and `LIVE_TEST_<SERVER>_PASSWORD` (`SERVER` is `MOBILIZON`, `FRIENDICA` or `GANCIO`, kept in the git-ignored `.env`):

    alias Bonfire.Federate.ActivityPub.Testing.Interop.Events

    mobilizon = Events.client(:mobilizon)
    {:ok, theirs} = Events.create_remote_event(mobilizon, %{title: "Probe", join: :open})
    me = Bonfire.Federate.ActivityPub.Testing.Interop.local_user("myuser")
    {:ok, event} = Events.fetch_event(theirs.ap_id)
    Bonfire.Gatherings.RSVPs.answer(me, event, :going)

It acts as a real person: the events it creates are visible to whoever can see that account's events, and are not deleted afterwards (use `delete_remote_event/2`).

# `t`

```elixir
@type t() :: %Bonfire.Federate.ActivityPub.Testing.Interop.Events{
  auth: term(),
  base: String.t(),
  password: term(),
  profile: term(),
  server: :mobilizon | :friendica | :gancio,
  user: term()
}
```

# `account_id`

Friendica's contact id for a handle or actor URL (it looks the account up, fetching it if needed).

# `activities`

Who answered, as the account sees it on Friendica: a map with `attendyes`, `attendmaybe` and `attendno`, each a list of accounts. `nil` on a failed read.

# `answer_invitation`

Answers an invitation to a group (the `id` from `membership/2`) with `:accept` or `:reject`.

# `ap_id`

The AP id of an event here or of a remote one, or nil when it has no AP object (eg. a private one nobody was invited to).

# `ask_person`

Prints what the person at the remote is to do, and how long the run waits for it.

# `attend`

Answers an event on Friendica (`/api/friendica/activity/attendyes`, `attendmaybe`, `attendno`): `:going`, `:interested` or `:not_going`, or `{:undo, answer}` to take that answer back. A new answer replaces the earlier one. `status_id` is `resolve/2`'s. Friendica has no way to ask to attend, and no organiser to approve it.

# `await_answer`

Waits up to `seconds` for `person`'s answer to `event` here to be `answer` (nil: none). Returns whether it was.

# `calendar_event`

The event at `uri` in the account's Friendica calendar (`/api/friendica/events`), with its `name`, `desc`, `start_time` and `end_time`, or nil (also on a failed read). Friendica lists an event there once the account has its own copy of it, eg. after answering it or following its organiser, not after only looking it up with `resolve/2`. Reads the first 1000, oldest first.

# `client`

The logged-in client for `server` (`:mobilizon`, `:friendica` or `:gancio`), or `nil` when it is not configured. Raises when the login is refused, without naming the credentials.

Logs in once per VM and reuses the session, as Mobilizon limits `login` per IP and per email. A session that expired is not renewed: restart the VM (or `forget/1`).

# `configured?`

Whether all three `LIVE_TEST_<SERVER>_*` variables of `server` are set (a blank one counts as unset), so a test can skip itself. Does not contact the server.

# `create_event`

Creates an event here as the composer does for the preset (`"open"`, `"ask_to_attend"`, `"local_community"` or `"private"`), starting in a week, with a name, place, online link and image. `attrs` are merged into the event's attrs. Returns `{:ok, event}`.

A `private` one is sent to nobody until someone is invited (`Bonfire.Gatherings.RSVPs.invite/4`).

# `create_group`

Creates a public group on Mobilizon that only invited people can join, giving `{:ok, %{"id", "url", "preferredUsername"}}`. Delete it with `delete_group/2`.

# `create_remote_event`

Creates a test event on the remote, starting in a week and lasting two hours, and gives `{:ok, %{ap_id:, id:, uuid:, title:, starts:, ends:, place:, online_url:}}` (`ap_id` is what we fetch).

`attrs`: `:title` (required), `:description`, `:place` (a name), `:address`, `:online_url`, `:image` (a PNG or JPEG as `%{path:, filename:}`, eg. `Bonfire.Files.Simulation.image_file/0`), and per server:

- Mobilizon: `:join` (`:open`, the default, or `:ask`). It has no event visible to chosen people only for a personal profile (`PUBLIC` and `UNLISTED` can both be fetched by anyone with the link).
- Friendica: `:allow` (a list of contact ids, see `account_id/2`) makes the event private to them. `:online_url` and `:image` have no field there, so the link goes in the description and the image is ignored. `:join` does nothing.
- Gancio: `draft: true` makes it unpublished. `:join` does nothing, as Gancio takes no answers.

# `decide_participation`

Accepts (`:participant`) or refuses (`:rejected`) a participant of an event the account organises.

# `delete_group`

Deletes a group made with `create_group/2`.

# `delete_remote_event`

Deletes an event made with `create_remote_event/2`. Friendica and Gancio delete by their own id, Mobilizon by `deleteEvent`.

# `deliveries`

The deliveries `forward_deliveries/1` sent to this process, oldest first, as `%{document:, inbox:, status:}`, once none has arrived for `quiet` ms.

# `fetch_event`

Fetches the event at `ap_id` (a signed request from this instance) and waits up to `seconds` for it to become a native event here: `{:ok, event}` or `{:error, reason}`.

# `fields`

The fields of an event here, to compare with what a remote says of it.

# `follow_account`

Follows an account (a contact id of `account_id/2`), so Friendica knows it as a contact.

# `follow_group`

Follows a group (the `id` from `interact/2`) as the account's default profile. It is what Mobilizon offers on an invite-only group, which it lets nobody ask to join.

# `forget`

Drops the cached session of `server`, so the next `client/1` logs in again.

# `forward_deliveries`

Forwards every delivery of this instance (with the receiver's status) to `pid` as `{:delivered, document, context}`, while still feeding the observer already configured. Returns a function that puts the earlier observer back.

# `group_role`

The role in a group the account is a member of, by its `preferredUsername`, of the person whose profile is `actor_url`, or nil (also on a failed read).

# `interact`

Mobilizon's `interact(uri)`: makes the server fetch (with its own signed request) the event at `uri`, and gives `{:ok, event}` with its `id`, `uuid`, `url`, `title`, `beginsOn`, `endsOn`, `joinOptions`, `onlineAddress`, `physicalAddress` and `picture`, or `{:error, reason}` when it can get none. Only a public or unlisted event can be found this way. A group is found too, with its `id` and `url`.

# `invite_to_group`

Invites the person with this address (`name@host`) to a group the account moderates.

# `join_event`

Joins the Mobilizon event (the `id` from `interact/2`) as the account's default profile, giving `{:ok, %{"id", "role"}}`.

# `leave_event`

Leaves a Mobilizon event the account joined.

# `listed?`

Whether `activities/2` lists, under `key` (eg. `"attendyes"`), an account whose entry mentions `needle` (our username or host).

# `membership`

The account's own membership (`id` and `role`, eg. `INVITED` or `MEMBER`) of the group at `group_url`, or nil when it has none (also on a failed read). Looks at its latest 50.

# `my_role`

The account's own participation in the event (its `role`, eg. `PARTICIPANT`, `NOT_APPROVED` or `REJECTED`), as the server records it, or nil when it has none (also on a failed read).

# `organiser_ap_id`

The organiser's AP id, as the event's document names it.

# `participant`

The participant of `participants/2` whose profile is `actor_url`, or nil (also on a failed read).

# `participants`

The participants of an event the account organises (Mobilizon shows them to nobody else), each with `id`, `role` (eg. `PARTICIPANT`, `NOT_APPROVED`) and `actor`. Only the first 50.

# `public_participation`

What someone who is not logged in sees of the event's participants and counts: `{:ok, %{"participants", "participantStats"}}`.

# `resolve`

Makes Friendica fetch the post or event at `uri` (with its own signed request) and gives `{:ok, status}`, whose `id` is what `attend/3` and `activities/2` take; `{:error, :not_found}` when it cannot read it.

# `unfollow_group`

Unfollows a group followed with `follow_group/2`.

# `unsigned_fetch`

An unsigned GET of `url`, as an outsider with no account fetches it: `{status, body}`, or `{:error, reason}`. A signed outsider is a remote server that was not invited: use `interact/2` or `resolve/2` from its account.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
