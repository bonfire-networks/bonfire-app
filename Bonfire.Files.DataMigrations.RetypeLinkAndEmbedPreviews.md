# `Bonfire.Files.DataMigrations.RetypeLinkAndEmbedPreviews`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/data_migrations/retype_link_and_embed_previews_data_migration.ex#L1)

Types again each link preview saved as `link`, `video/embed` or `audio/embed`, as a new one is typed now (`Bonfire.Files.link_type/2`):
- a news article's oEmbed card (a `rich` iframe of the article) was taken for a player, so it showed in the video feeds and as a player, and becomes a `link`; real players get the same type again;
- a link to a page of a kind (an event, a book, a place…) gets that kind. `Bonfire.Files.DataMigrations.RetypeLinkPreviews` does this too, but an instance that ran it before links got their page's kind kept them as `link`.

`RetypeLinkPreviews` only selects previews with no `/` in their type, so it doesn't reach the embeds. Safe to re-run.

# `down`

```elixir
@spec down() :: :ok
```

# `up`

```elixir
@spec up() :: :ok | no_return()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
