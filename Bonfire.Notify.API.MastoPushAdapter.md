# `Bonfire.Notify.API.MastoPushAdapter`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/api/masto_push_adapter.ex#L1)

Mastodon-compatible push subscription API adapter.

Implements the Mastodon push subscription API:
- POST /api/v1/push/subscription - Create subscription
- GET /api/v1/push/subscription - Get current subscription
- PUT /api/v1/push/subscription - Update subscription alerts/policy
- DELETE /api/v1/push/subscription - Delete subscription

Also the one place that translates between Mastodon's vocabulary and ours. A subscription's `alerts` map is keyed by Mastodon's notification types (`favourite`, `reblog`, `follow_request`, …) because a Mastodon client wrote it; everywhere else in this extension speaks Bonfire verbs. Keeping the translation here is what stops `favourite` leaking into our own API and into the channels.

# `accepts?`

Whether a subscription will take this kind of notification, as far as Mastodon's rules are concerned.

Two rules, both Mastodon's own. A subscription a Mastodon client created can only be sent a verb Mastodon has a name for, since its payload has to say which `notification_type` this is and the client has no way to render one it doesn't know. And a subscription carrying an `alerts` map is bound by it: the API documents every `data[alerts][*]` as defaulting to **false**, so a type the client did not ask for is a type it does not want. Absent is "no", not "no opinion".

A subscription with neither came from somewhere else, and Mastodon's rules have nothing to say about it: the person's settings decide, which the fan-out has already applied.

Translation happens here so the channels never handle Mastodon's vocabulary.

# `alert_key`

Mastodon's name for a Bonfire verb's notifications, or nil for a verb Mastodon has no type for.

A verb with no Mastodon name cannot be muted by a Mastodon client, since the client has no way to refer to it, and cannot be delivered to one either.

Takes the verb as an atom or as the string a delivery job carries it as, since job arguments are JSON and come back with everything spelled out.

# `create`

Creates a new push subscription for the current user.

Expects params in Mastodon format:
```
{
  "subscription": {
    "endpoint": "https://push.example.com/...",
    "keys": {"p256dh": "...", "auth": "..."}
  },
  "data": {
    "alerts": {"mention": true, "reblog": false, ...},
    "policy": "all"
  }
}
```

# `delete`

Deletes the current user's push subscription.

Returns empty 200 on success.

# `format_response`

Formats a subscription into Mastodon API response format.

# `masto?`

Whether a Mastodon client is what will read this, and so whether its payload is ours to shape.

Read from the device, since a push endpoint is only ever read by the software that registered it.

# `payload`

Mastodon's push payload for one subscription and one notification.

Its own shape: seven flat keys, where ours nests what a service worker reads. `access_token` is what makes it useful, since a client is only told *that* something happened and then fetches the notification itself, so a payload without a usable token is no payload at all and the delivery is cancelled rather than sent in a shape the client cannot read. Looking the token up here rather than storing its value is what makes a revoked authorisation stop these pushes with nothing wired to it.

`preferred_locale` is the language the fan-out assembled this in, and `notification_id` is the activity id, which is what our own Mastodon notifications API calls a notification's id.

# `provider_for`

Which provider a subscription created here is, meaning which shape of payload its client can read.

The route says so where it knows: `POST /api/v1-bonfire/push/subscription` is the same action reached by a path that declares the caller as one of ours, which is how our service worker re-registers a rotated endpoint without being mistaken for a Mastodon client. Left unsaid, it follows how the request authenticated, since a Mastodon client authorises with a token while our own pages carry a session.

Getting this wrong is not a cosmetic mistake: a subscription of ours marked as a Mastodon client's is sent a shape it cannot read, and having no token to carry, is in fact sent nothing at all.

# `show`

Gets the current user's push subscription.

Returns 404 if no subscription exists.

# `update`

Updates the current user's push subscription alerts and/or policy.

Does NOT update the endpoint or keys - only alerts/policy can be modified.

Expects params:
```
{
  "data": {
    "alerts": {"mention": true, "reblog": false, ...},
    "policy": "follower"
  }
}
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
