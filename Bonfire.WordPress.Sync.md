# `Bonfire.WordPress.Sync`
[🔗](https://github.com/bonfire-networks/bonfire_wordpress/blob/main/lib/sync.ex#L1)

Keeps an imported WordPress site in sync: the site pings Bonfire through WordPress's "update services" (Settings > Writing), on publishing or editing a post, and Bonfire fetches what changed since its last sync through the site's REST API (`Bonfire.WordPress.API`), importing each post with `Bonfire.WordPress.Posts.import_post/2`.

One site per instance, like Ghost's (`Bonfire.Ghost`), in config read with `Config.get`: `site_url`, `auto_import_as` (the user whose import it is, who the posts come in as) and `last_sync`. The export import fills in the first two (see `remember_site/2`), and the sync job updates the last.

The ping isn't authenticated, but all it can do is make Bonfire fetch from the configured site, from the site itself.

# `auto_import_as`

The id of the user whose import the configured site is, or nil.

# `check_removals`

Queues a check for posts gone from the configured site (unpublished or deleted there, which sends no ping) when one is due: never checked, or checked longer than `removal_check_every/0` ago. Called on a schedule (see `Bonfire.WordPress.RemovalCheck`). Returns whether one was queued.

# `imported?`

Whether `site` was imported from an export, so a sync finds its uploads here and needn't ask its media API (see `mark_imported/1`).

# `last_removal_check`

When the last check for posts gone from the site ran, as a `DateTime`, or nil (see `check_removals/0`).

# `last_sync`

When the last sync started, as a `DateTime`, or nil.

# `mark_imported`

Records that `site` was imported from an export (see `imported?/1`).

# `perform_import`

Syncs the configured site (the job's identifier): every post and podcast episode changed there since the last sync, imported as the user whose import the site is. A post already imported gets the site's edit: the site wins, so an edit made here is overwritten (see `Bonfire.WordPress.Posts.import_post/2` with `update: true`). Remembers when it started, so the next sync starts there.

# `ping`

Takes a ping from a site: queues a sync when `home_url` is the configured site's (`:queued`), else does nothing (`:ignored`).

# `post_into_group`

The id of the group (or topic) the site's posts go into, or nil when unset or blank, like Ghost's `post_into_group`.

# `remember_site`

Configures `site` as the instance's WordPress site, imported by `user`, if no site is configured yet or it's the same site. A different configured site is left as it is (returns `{:error, :other_site}`), so one import can't silently replace another's sync.

# `removal_check_every`

How long after one check for posts gone from the site the next is due, in milliseconds: a day unless configured.

# `sanitise`

How the body of a post imported from the site is sanitised (see `Bonfire.Common.Text.maybe_sane_html/2`): `:imported` (the default) keeps its figures, captions and block classes, `:strict` keeps only basic formatting, `:unsafe` keeps the HTML as it came.

# `site_key`

A site's URL as a key that doesn't depend on its scheme or a trailing slash, eg. `www.example.com/blog`, or nil.

# `site_url`

The configured WordPress site's URL, or nil.

# `takeover_media`

Queues storing the configured site's imported media here, from `folder` (its uploads folder copied to this server, see `Bonfire.WordPress.Takeover.Media.run/2`), as `user`, who must be an instance admin. It shows in their background jobs, with what it couldn't store.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
