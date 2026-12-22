# `Bonfire.Gatherings.APActivityEventsMigration`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/migrations/apactivity_events_migration.ex#L1)

The one-off conversion of events stored as APActivities (their AS2 `Event` json) into native `Bonfire.Gatherings.Event`s, run by a DataMigration. Kept in `lib/` (as `Bonfire.Articles.PostsToArticlesMigration` is) so it can be tested.

An event keeps its pointer id, so what is keyed on it stays: its activity and feed rows, tags, boundary, creator, and the AP object pointing at it. It gets its own mixins from the json (post content, time span with its zone, and its place when the nested Place became a Geolocation), its pointer moves to the Event table, and its APActivity row is removed. One with no start is left as it is, as an event needs one.

# `base_query`

The APActivities whose json is an `Event` with a start (the object itself, or wrapped in an activity).

# `migrate`

Converts each of `rows` (from `base_query/0`), one transaction each, in the repo given as `opts[:repo]` (a migration passes the one it runs on), else the normal one.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
