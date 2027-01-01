# `Bonfire.Invite.Links.Invitations`
[🔗](https://github.com/bonfire-networks/bonfire_invite_links/blob/main/lib/invitations.ex#L1)

Inviting people to a group or event by name, and sharing a post or article with them (`Bonfire.Invite.Links` is for doing either with a link).

For a group or event, who may invite, who can be invited and what they are allowed is up to its context module, through `invite(inviter, person, object, opts)`. Anything else is shared: the people picked may participate in it, on that object alone, unless it is public already. Either is recorded as `Bonfire.Invite.Links.Invited`, which tells the person in their notifications.

# `delete`

Removes the person's invitation to the object, if any, and its notification.

# `find`

The edge of the person's invitation to the object, or nil.

# `invite_all`

Invites the people picked, and the members of the circles picked (only those the inviter may see), one by one. `params` has their ids, as lists or comma-separated: `"people"` and `"circles"`, or `"invite_ids"` and `"invite_circle_ids"`. `"signup"` (or `"invite_with_signup"`) says whether those told in a direct message may also sign up here with its link (`send_message/4`).

Returns `{how many were invited, [{name, reason}] for those who could not be}`. Someone who was invited before, or has answered, is in neither. Someone who is already a member is only among the latter if they were picked by name, as whoever picks a circle means those of it who aren't in yet. So `{0, []}` is that there was nobody new to invite.

# `list_people`

The people invited to the object who haven't joined or answered yet (which removes the invitation), latest invited first, with their profile and character. Checks nothing: it is for the context module of the object, once it has.

# `local_invitees`

Our people that an ActivityPub `Invite` (its data) is addressed to by name, in `target` or any of its recipients. A followers or public address names no one.

# `may_share?`

Whether someone may share something (that isn't a group or event) with people they pick: anyone may if it is public, as that only tells people, and otherwise those who may both invite to it and grant permission on it. Given the boundary the page loaded rather than the object, it costs no query.

# `reads_invite?`

Whether the software of a person's instance reads an ActivityPub `Invite` to this kind of thing (`:event` or `:group`), going by the names and minimum versions in `config :bonfire_invite_links, Bonfire.Invite.Links, invite_software: [event: %{}, group: %{}]`. If not, or if we can't tell, they need telling another way (`send_message/4`), as an ignored `Invite` tells nobody.

For someone on another instance, with `character: [:peered]` loaded. Asks their instance if its software isn't cached, so don't call it inside a transaction.

# `record`

Records that `inviter` invited the person to the object, and tells the person. Returns `{:ok, invited}` with its `edge`.

With `tell_by: :message` (see `tell_by/3`) they are sent a direct message too, and an error is returned if that can't be sent, as nothing else would tell them. An ActivityPub `Invite` is the caller's to send, once this is stored.

Checks nothing and grants nothing: it is for the `invite/4` of a context module, once it has, in a transaction. Not for inviting someone twice, see `find/2`.

# `send_message`

Tells someone of their invitation in a direct message from the inviter, with a link that leads to the group's or event's page, which it lets them read. The link works once, and expires as a new invite link does by default. With `with_signup: true` it also lets them sign up to an invite-only instance, if the inviter may invite to the instance (otherwise that is left out).

For anything else, it is a link to read it, or its normal address with `public: true`.

Checks and grants nothing, as `record/4`. Returns `{:ok, message}` or an error, such as when the inviter may not message them.

# `tell_by`

How to tell someone of an invitation to this kind of thing (`:event` or `:group`, or `:read` for something shared, for which no software is known to read an `Invite`), beyond their notifications here: nil for someone here (or with `skip_federation: true`), `:invite` for an ActivityPub `Invite` where their software reads one, and otherwise `:message` for a direct message with a link. Call it before a transaction, as it can make a request (`reads_invite?/2`).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
