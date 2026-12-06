# `Bonfire.Articles.PostsToArticlesMigration`
[🔗](https://github.com/bonfire-networks/bonfire_articles/blob/main/lib/posts_to_articles_migration.ex#L1)

Logic for the one-off backfill that converts existing long-form Posts into the
Article type (by flipping their pointer `table_id`). Kept in `lib/` (rather than
inline in the migration file) so it's unit-testable. The migration file delegates
here.

Qualifying = currently a Post, has a title (`name` length > 2), a body longer than
the (now-retired) article character threshold, and is not a reply.

# `base_query`

Selects the ids of Posts that qualify to become Articles.

# `migrate`

Flips the given pointer rows' `table_id` from Post to Article, in the repo given as `opts[:repo]` (a migration passes the one it runs on), else the normal one.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
