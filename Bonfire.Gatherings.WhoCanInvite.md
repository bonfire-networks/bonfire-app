# `Bonfire.Gatherings.WhoCanInvite`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/contexts/who_can_invite.ex#L1)

Who may invite people to an event that only invited people may attend (membership `invite_only`), as the choice made when it was created. It is kept in the `info` map of the event's `extra_info` (`"who_can_invite"`), with the links, since it is one value that belongs to that event alone and is read only when someone invites.

The levels:
  * `"organisers"` - those who hold `:invite` on the event can invite (the organiser always does), and the people they invite do not get it
  * `"one_level"` - the people invited by the organiser (or by someone who holds `:administer` or `:mediate` on the event) get `:invite`, and the people they invite do not (the default)
  * `"chain"` - everyone invited gets `:invite`

The choice a person makes for events they create comes from the `[:bonfire_gatherings, :default_who_can_invite]` setting.

# `cast`

The level as a string if it is one, else nil.

# `default`

The level a person's new events get: their (else the instance's) setting if it names a level, else `one_level`. A user whose settings are not loaded (as one who comes in over ActivityPub is) has them loaded.

# `get`

The level the event has, or the default one if none was kept.

# `level?`

Whether the value (a string, or an atom of one) is a level.

# `levels`

The levels, in the order they are offered.

# `put`

Keeps the level for the event, with any other value its `extra_info` holds. Returns `:ok`, or `{:error, reason}`.

# `set_up`

Sets an invite-only event made here up for invitations: keeps its level (`level`, else the creator's default), and gives its creator `:invite` on the event's own ACL, which is made if it has none, so the invitations grant from it. Returns `:ok`, or `{:error, reason}`; nothing is done for a creator on another instance, whose host takes care of its invitations.

# `setting_keys`

The setting that holds the default level.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
