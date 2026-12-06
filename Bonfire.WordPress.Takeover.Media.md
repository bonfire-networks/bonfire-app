# `Bonfire.WordPress.Takeover.Media`
[🔗](https://github.com/bonfire-networks/bonfire_wordpress/blob/main/lib/takeover/media.ex#L1)

Stores the files of a WordPress site's imported `Media` here, at takeover, from a copy of the site's uploads folder on the server (see `run/2`).

An import makes a `Media` for each upload a post shows, pointing at the file on the site, with a locator in the site's `/files/redir` storage (see `Bonfire.WordPress.Posts.redir_storage/1`), which a lookup resolves to the site while it's up. This gives each of them its file, resized as an upload of its type is, in this instance's storage at its locator's path (`Bonfire.Files.store_at/3`), and only once all of them are stored makes the site's key an alias of this instance's storage, so the bodies' markers lead to the stored files with no lookup. Only the resized copy is kept, so the copied folder can be removed afterwards.

Run when an instance admin decides, not at startup: it isn't registered as a migration.

# `down`

```elixir
@spec down() :: :ok
```

# `run`

Stores the files of `site`'s imported `Media` that aren't stored yet, each found in `folder` (the site's `wp-content/uploads` folder copied to this server, or the site's root folder holding it): from the upload's original when the folder has it, else the size the post shows. Never fetched from the site.

Returns `{:ok, %{stored: count, not_stored: [%{id:, url:, reason:}]}}`. A `Media` whose file isn't in the folder (or can't be stored) is reported, and the others are still stored; the site's key becomes an alias of this instance's storage only when none of its `Media` is left to store, so a later run, once the missing files are added, finishes it.

# `up`

```elixir
@spec up() :: :ok | no_return()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
