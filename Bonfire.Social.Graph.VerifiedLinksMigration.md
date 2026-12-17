# `Bonfire.Social.Graph.VerifiedLinksMigration`
[🔗](https://github.com/bonfire-networks/bonfire_social_graph/blob/main/lib/verified_links_migration.ex#L1)

Logic for the one-off backfill that gives the links verified before `Bonfire.Social.Graph.Aliases` listed the users they are verified for (stored as `true`) their list. Kept in `lib/` (rather than inline in the migration file) so it is unit-testable. The migration file delegates here.

For a rel=me link (`metadata.rel_me.verified`), the users who alias the link and whose profile address is among the rel=me links saved from the page (`metadata.rel_me.urls`) are listed: the same check `Aliases.add/3` runs, with no fetch. For a sign-in provider link (`metadata.verified`), the user who made the link media is listed if they still alias it: nothing else records who signed in with it.

Limitations: the saved rel=me links are from the page's first fetch, so a page that linked back to someone later isn't seen; a second user who signed in with the same provider link is not listed (they can sign in again); a link nobody is confirmed for gets an empty list.

# `base_query`

Selects the link media still holding `true` for who it is verified for, with the metadata and creator the check needs.

# `migrate`

Replaces the `true` of the given link media rows with the ids of the users it is verified for, in the repo given as `opts[:repo]` (a migration passes the one it runs on), else the normal one. A link media that no longer holds `true` is left as it is.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
