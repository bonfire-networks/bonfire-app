# `ActivityPub.Web.ActivityPubController`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/web/controllers/activity_pub_controller.ex#L1)

Endpoints for serving objects and collections, so the ActivityPub API can be used to read information from the server.

Even though we store the data in AS format, some changes need to be applied to the entity before serving it in the AP REST response. This is done in `ActivityPub.Web.ActivityPubView`.

# `activity_object`

The same stored activity as `object/2`, rendered in its FEP-1b12 shape (announcing the activity rather than the object).

A group relay is delivered as both shapes, because the threadiverse accepts only the wrapped one and the Pleroma/Misskey/GoToSocial family only the other. Both ids therefore have to resolve, and each has to return what was delivered under it: a receiver that re-fetched this id and got the object form would get back exactly the shape it could not parse.

One stored row, two ids, the path choosing the rendering.

# `actor`

# `actor_by_id`

# `ap_route_helper`

# `collection`

# `followers`

# `followers_by_id`

# `following`

# `following_by_id`

# `json_object_with_cache`

# `maybe_inbox`

# `maybe_inbox_by_id`

# `mls_messages`

# `mls_messages_by_id`

# `object`

# `outbox`

# `outbox_by_id`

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

# `shared_outbox`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
