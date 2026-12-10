# `Bonfire.Gatherings.Workers.BustUpcomingEmbed`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/workers/bust_upcoming_embed.ex#L1)

Drops the saved copies of the upcoming events embed (`Bonfire.Gatherings.Web.WidgetUpcomingEventsLive`), so events that have ended since leave it. Run daily by `Oban.Plugins.Cron`: an event passing changes nothing that would bust them, unlike creating or editing one (`Bonfire.Gatherings.Events`), and a saved copy on disk has no expiry of its own.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
