# `Bonfire.Notify.WebPush`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/web_push.ex#L1)

Manages web push subscriptions and sends notifications using ExNudge.

Also the web-push delivery channel: `configured?/0`, `targets/2`, `target/2` and `deliver/3` implement `Bonfire.Notify.Channel` for one recipient and one browser at a time, which is what a delivery job asks for.

Every query here is scoped to `Bonfire.Notify.WebPushDevice.providers/0`, because a person's subscriptions point at whatever devices they have registered and a phone's APNs token is not ours to send to. That set has two members: a client of ours, and a Mastodon client reached identically but sent a payload of its own shape.

# `configured?`

Whether web push can be sent at all on this instance, meaning VAPID keys are configured.

# `deliver`

Sends one notification's content to one browser, and records what came back.

The response decides the job's fate rather than just being logged: a gone endpoint is deactivated and cancelled (there is nothing to retry), a rate limit is a snooze, a server error is worth retrying, and a rejected request means our own configuration is wrong, so retrying it five times only delays the same failure.

# `ex_nudge_module`

# `format_push_message`

Helper to format a push notification message.

# `generate_keys_env`

# `get_user_subscription`

Gets the user's most recently used web subscription.

# `list_all_subscriptions`

Every active web subscription on the instance, or every inactive one.

# `list_subscriptions`

Lists active web subscriptions for the given user ids, each preloaded with its device.

# `remove_subscription`

Removes a device row by its id, and with it everyone's links to it.

# `remove_subscription_by_endpoint`

Removes a browser's device row by endpoint, and with it everyone's links to it.

For a push service telling us an endpoint is gone, which is about the device rather than about anyone's choice. A person turning push off is `unsubscribe/2`.

# `subscribe`

```elixir
@spec subscribe(String.t(), map() | String.t()) ::
  {:ok, Bonfire.Notify.UserPushSubscription.t()}
  | {:error, Ecto.Changeset.t() | atom()}
```

Registers a push subscription for a user.

Finds or creates the device row by endpoint, then links the user to it, with their own preferences if any came along.

# `subscribed_at?`

Whether a notification reaches this person at this endpoint, without a page open.

Not the question a page can answer on its own. All a page sees is whether the browser holds a subscription, and a shared browser keeps that subscription while one of the people signed into it turns push off, so only the link says whether *this* person would be reached. What an open page's fallback notification turns on, which is why it asks the server rather than deciding alone.

# `target`

Re-reads one subscription at delivery time, as this person's link to the device.

The link rather than the device row, because a browser can be shared: delivering to the device alone would hand someone else's notification to whoever holds the browser now. A device that rotated its endpoint or was pruned is simply not found.

# `targets`

Every browser these people have subscribed that will take this kind of notification, in one query.

Two things on the link can narrow it, both already loaded with the row, so neither costs a query: a subscription whose policy is `none` takes nothing at all, and one a Mastodon client created takes only the types that client asked for, which is that API's own rule and lives with it. A subscription from anywhere else carries no such map, so the person's settings alone decide.

# `unsubscribe`

Turns push off for one person on one browser, by that browser's endpoint.

Their subscription goes; the device row only goes when nobody is subscribed to it any more. That order is what makes a shared browser safe: deleting the device because one account turned push off would silently unsubscribe every other account signed into it.

Answers `:last_one` when the device went too, since that is when the browser's own subscription is worth dropping, and `:others_remain` when it did not.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
