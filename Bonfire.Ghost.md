# `Bonfire.Ghost`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/integration.ex#L1)

Ghost blog integration for Bonfire.

Provides configuration helpers and API clients for Ghost CMS via both the
Content API (for public posts) and Admin API (for members, drafts, etc.).

For API calls use the underlying modules directly:

    {:ok, c} = Bonfire.Ghost.client()
    Bonfire.Ghost.API.list_posts(c, limit: 5)

    {:ok, c} = Bonfire.Ghost.admin_client()
    Bonfire.Ghost.AdminAPI.list_members(c, limit: 50)

## Configuration

Add to your config:

    config :bonfire_ghost,
      ghost_url: "https://your-blog.ghost.io",
      content_api_key: "your_content_api_key_here",
      admin_api_key: "id:secret_hex"  # Optional, for member access

# `admin_api_key`

Returns the configured Ghost Admin API key, or nil if not configured.

# `admin_client`

Creates an Admin API client with the configured credentials.

Returns `{:ok, client}` if configured, `{:error, :not_configured}` otherwise.

# `admin_configured?`

Returns true if Admin API is configured (ghost_url and admin_api_key).

# `api_key`

Returns the configured Ghost Content API key, or nil if not configured.

# `auto_import_as`

The user id that imported articles (and guest-created generic embed thread anchors)
are attributed to, or nil.

This is the instance's "post on our behalf" identity. It is the *only* trusted source
for an import's author — an embedding page may not supply one (the comments embed
ignores author/audience params, and never creates Ghost articles at all — see
`Bonfire.Ghost.EmbedHelper.get_post_for_article/2`). Same `Config.get` caveat as
`post_into_group/0`.

# `client`

Creates a Content API client with the configured credentials.

Returns `{:ok, client}` if configured, `{:error, :not_configured}` otherwise.

# `configured?`

Returns true if both ghost_url and api_key are configured.

# `declared_extension`

# `ghost_url`

Returns the configured Ghost blog URL, or nil if not configured.

# `imported_articles_count`

Counts articles imported from the Ghost blog at `blog_url`.

Imported articles store their Ghost page URL as the `canonical_uri` on a `Peered` row, so we count the rows whose `canonical_uri` starts with the blog URL. Pass the blog's public site URL (the Ghost Content API `settings.url`, which is what article URLs actually use) — falling back to the configured `GHOST_URL` when unknown. Returns an integer, or `nil` when no usable URL is available.

Note: `canonical_uri` is unindexed, so this is a table scan; fine for this admin-only settings page, but add an index (or revive a peer-based count) if it ever runs hot.

# `post_into_group`

The group/topic id (or @username) that imported articles are posted into, or nil.

Read via `Config.get` (the app-env), not `Settings.get(:instance)`: the `:bonfire_ghost`
instance branch can contain non-atom keys, which breaks `Settings.get`'s keyword-path
lookup — see `Bonfire.Ghost.Workers.ArticleWebhookWorker.auto_import_enabled?/0`.

# `public_url`

The blog's PUBLIC site URL (which imported articles' `canonical_uri` actually uses) for matching imported content.

Distinct from `ghost_url/0`, which is the API/admin base: a Ghost-hosted site's API host (e.g. `https://foo.ghost.io`) differs from its public domain (e.g. `https://foo.de`, which the ghost.io host merely redirects to), and article URLs are stamped with the public domain, so matching `canonical_uri` against the API base finds nothing.

Resolved from the Ghost Content API `settings.url` (the same value the settings page shows), cached because callers like `imported_ghost_author?/1` run in the login-critical path. Falls back to `ghost_url/0` when Ghost is unconfigured or unreachable.

# `repo`

# `request_timeout`

How long (ms) to wait on a Ghost API response before giving up. Default 8s.

Kept short on purpose: Ghost is called synchronously from request-critical paths (the gated-login
provider, inside the login request; the comments embed, during LiveView mount), so a hung Ghost
must fail fast rather than pin those processes.

# `sanitise`

How the body of an article imported from the blog is sanitised (see `Bonfire.Common.Text.maybe_sane_html/2`): `:imported` keeps its figures, captions and card classes, `:strict` keeps only basic formatting, `:unsafe` keeps the HTML as it came. Unset is `:imported`. Same `Config.get` caveat as `post_into_group/0`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
