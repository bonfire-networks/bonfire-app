# `Bonfire.Gatherings.Acts.Membership`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/acts/membership.ex#L1)

Applies who may attend an event (a slug of the `membership` dimension: `open`, `local:members`, `on_request` or `invite_only`) to the event the epic has just stored, inside the same transaction as the insert, so an event whose membership is refused is not stored. It runs before the event is federated, as what is sent of how it takes answers is read from that membership.

Epic Options:
  * `:membership` - the slug to apply; without one, the default event preset of the person who makes the event (`Bonfire.Gatherings.EventPresets.default_key/1`: their setting, else the one that follows their default post boundary). `false` applies nothing: for an event whose attendance is settled by the caller (one that came in as an AP object).
  * `:who_can_invite` - for an `invite_only` event made here, who may invite people to it (a level of `Bonfire.Gatherings.WhoCanInvite`); without one, the setting of the person who makes the event. The creator is given `:invite` on such an event.
  * `:current_user` - the person who makes the event, who may configure it.

Act Options:
  * `:on` - key to find the stored event at, default: `:event`.

An event only people invited may attend (`invite_only`) is let join by the people it is shown to (those mentioned or picked in its boundary), as the slug alone grants no one `:join`.

On any other, whoever can see it may invite to it (`Bonfire.Gatherings.WhoCanInvite.grant_viewers/1`).

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
