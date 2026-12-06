# `Bonfire.Files.DataMigrations.BareLinkPreviews`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/data_migrations/bare_link_previews_data_migration.ex#L1)

Removes the link previews saved with nothing to show before 24 November, with their attachment rows, so the next post of each link fetches it again:

- a fetch that failed: an error status, or a page with no title, description, image or embed. Its metadata has the `status_code` only an unfurl stores.
- a federated `Link` attachment named with its own URL (Gancio names an online event's link that way), which skipped our fetch and showed the URL as its title. Its metadata has `source_type: "activitypub"`, and its `media_type` is a `Link`'s.

- a federated `Link` attachment our unfurl found nothing for, saved as the bare link (eg. Akkoma's stats images on libera.site). Removing it removes that link from its post, if the post doesn't also have it in its text.

- a link to a fediverse object (`application/ld+json; profile=…activitystreams` or `application/activity+json`), saved as an attachment before quote Links with no quote `rel` (Bridgy Fed's, Friendica's `RE: <url>`) were recognised. The post's text has the link.

What has something to show is decided by `Bonfire.Files.Media.preview_worth_saving?/1`, as for a new fetch. Other Media (eg. a remote avatar, `"remote"` with empty metadata) are never selected.

Safe to re-run: a removed preview is no longer selected.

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
