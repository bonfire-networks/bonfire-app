# `Bonfire.Gatherings.Event.Create`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/acts/event.create.ex#L1)

Builds the initial `Bonfire.Gatherings.Event` changeset for the event-creation epic and registers it for insertion via `Bonfire.Ecto.Acts.Work`.

Epic Options:
  * `:current_user` — user that will create the event, required.
  * `:event_attrs` (configurable) — attrs to create the event from, required.

Act Options:
  * `:on` — key to assign the changeset to, default: `:event`.
  * `:attrs` — epic options key to find the attributes at, default: `:event_attrs`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
