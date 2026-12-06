# `Bonfire.Ghost.RuntimeConfig`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/runtime_config.ex#L1)

Runtime configuration for the Ghost extension.

## Environment Variables

  * `GHOST_URL` - Your Ghost blog URL (e.g., https://your-blog.ghost.io)
  * `GHOST_CONTENT_API_KEY` - Your Ghost Content API key (for public posts)
  * `GHOST_ADMIN_API_KEY` - Your Ghost Admin API key (for members, drafts, etc.)
  * `GHOST_WEBHOOK_SECRET` - Shared secret Ghost signs webhook payloads with
    (set the same value in the Ghost admin → Integrations → webhook "Secret" field).
    Used for both member sync and (opt-in) article auto-import webhooks. The
    latter is enabled per-instance via the `[:bonfire_ghost, :auto_import_articles]`
    setting (toggle on `/ghost/settings`); configure Ghost webhooks pointing at
    `/ghost/webhook/post.published`, `…/post.published.edited`,
    `…/post.unpublished` and `…/post.deleted`.
  * `GHOST_GATED_MODE` - When `true`/`1`/`yes`, the Bonfire login page hides
    password+signup and shows a passwordless email-only form. Members who
    exist in Ghost (with any active tier) are provisioned on demand when
    they request a login link.

## How to get API keys

1. Go to your Ghost Admin panel
2. Navigate to Settings -> Integrations
3. Click "Add custom integration"
4. Copy the **Content API Key** for reading public posts
5. Copy the **Admin API Key** for accessing members (format: `id:secret`)

# `config`

Sets runtime configuration for the extension (typically by reading ENV variables).

# `config_module`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
