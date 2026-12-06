# `ActivityPub.Web.WebFingerController`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/web/controllers/webfinger_controller.ex#L3)

# `host_meta`

Returns a compliant host-meta response per RFC 6415.
This enables WebFinger discovery by providing the template URL.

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

# `webfinger`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
