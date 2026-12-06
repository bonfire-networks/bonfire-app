# `ActivityPub.Web.C2SOutboxController`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/web/controllers/c2s_outbox_controller.ex#L1)

Controller for ActivityPub Client-to-Server (C2S) API outbox endpoints.

Handles POST requests to actor outboxes.

# `create`

Handles POST requests to /actors/:username/outbox (and the new-scheme
/<type>/:actor_id/outbox) for C2S API.

Who may publish here, and what becomes of the document, is `ActivityPub.C2S`' business — this
only turns its result into a response.

# `rate_limit`

Rate limit plug for controllers.

Reads configuration from `Application.get_env(:activity_pub, :rate_limit)[key_prefix]` with fallback to default options provided in the plug call.

## Options

  * `:key_prefix` - Prefix for the rate limit bucket key (required)
  * `:scale_ms` - Default time window in milliseconds (can be overridden by config)
  * `:limit` - Default number of requests (can be overridden by config)

## Examples

    plug :rate_limit, 
      key_prefix: :webfinger,
      scale_ms: 60_000,
      limit: 200

---

*Consult [api-reference.md](api-reference.md) for complete listing*
