# `Bonfire.Articles.Article`
[🔗](https://github.com/bonfire-networks/bonfire_articles/blob/main/lib/schemas/article.ex#L1)

A long-form Article. A `Needle.Virtual` (a DB view over the shared pointers
table, filtered by `table_id`) that reuses the same `PostContent` mixin as
`Bonfire.Data.Social.Post` — so an Article carries a title (`name`), `summary`
and `html_body` exactly like a Post, but is a distinct, indexable type.

Its associations (`:post_content`, `:activity`, `:created`, `:replied`, …) are
injected via `config :bonfire_articles, Bonfire.Articles.Article, code: …` in
`config/bonfire_data.exs`, mirroring `Bonfire.Data.Social.Post`.

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
