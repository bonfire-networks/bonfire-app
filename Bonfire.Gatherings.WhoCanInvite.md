# `Bonfire.Gatherings.WhoCanInvite`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/contexts/who_can_invite.ex#L1)

Who may invite people to an event. It is set as `:invite` grants on the event's own ACL, so whether someone may is one `can?(person, :invite, event)`.

Invitations are offered only where the event is hosted, so nobody gets `:invite` on an event hosted elsewhere. On one hosted here that is not invite only, anyone who can see it may (`grant_viewers/1`). On one only invited people may attend (membership `invite_only`), it is the choice made when it was created, kept in the `info` map of the event's `extra_info` (`"who_can_invite"`), with the links, since it is one value that belongs to that event alone and is read only when someone invites.

Limitations: the grants are made when the event is created or received, so someone it is shown to only later gets none, and making it invite only later does not take back those made before.

The levels of an invite-only event:
  * `"organisers"` - those who hold `:invite` on the event can invite (the organiser always does), and the people they invite do not get it
  * `"one_level"` - the people invited by the organiser (or by someone who holds `:administer` or `:mediate` on the event) get `:invite`, and the people they invite do not (the default)
  * `"chain"` - everyone invited gets `:invite`
  * `"anyone_who_can_see"` - whoever can see the event gets `:invite`, invited or not, and so does everyone invited

The choice a person makes for events they create comes from the `[:bonfire_gatherings, :default_who_can_invite]` setting.

# `cast`

The level as a string if it is one, else nil.

# `default`

The level a person's new events get: their (else the instance's) setting if it names a level, else `one_level`. A user whose settings are not loaded (as one who comes in over ActivityPub is) has them loaded.

# `get`

The level the event has, or the default one if none was kept.

# `grant_viewers`

Gives `:invite` on the event's own ACL (made if it has none) to everyone its boundaries let read it now (people, and circles such as local or guest), and to its creator. An event hosted elsewhere is left alone (`:ok`), as invitations are offered only where an event is hosted. Returns `:ok`, or the first refusal. Safe to repeat.

No permission is checked: for when the event is made or received, or a data migration. Someone it is shown to later gets nothing until it is called again, and nothing is taken back from someone who can no longer read it (they cannot invite, as `Bonfire.Gatherings.RSVPs.invite/4` asks that they read it). Costs a query for who reads it, and a write for each of them.

# `level?`

Whether the value (a string, or an atom of one) is a level.

# `levels`

The levels, in the order they are offered.

# `put`

Keeps the level for the event, with any other value its `extra_info` holds. Returns `:ok`, or `{:error, reason}`.

# `set_up`

Sets an invite-only event made here up for invitations: keeps its level (`level`, else the creator's default), and gives its creator `:invite` on the event's own ACL, which is made if it has none, so the invitations grant from it. With the level `anyone_who_can_see`, those who can see it get it too (`grant_viewers/1`). Returns `:ok`, or `{:error, reason}`; nothing is done for a creator on another instance, whose host takes care of its invitations.

For an event that is not invite only, call `grant_viewers/1` instead: it has no level to keep.

# `setting_keys`

The setting that holds the default level.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
