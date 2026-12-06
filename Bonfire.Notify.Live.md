# `Bonfire.Notify.Live`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/live.ex#L1)

Delivery to whoever is connected right now: an open page, which shows it as a toast (and, with permission, as an OS pop-up), and the native app's SSE stream.

It is what push falls back to wherever push does not work, so it follows the same switch (`Bonfire.Notify.Preferences`' `channels` config maps it to `:push`), and it is a channel so that the fan-out decides it like the others: who can still see the activity, who has not seen it yet, what it was for each of them, and whether they want that kind.

Unlike the push channels it is immediate (`immediate?/0`): a notification shown late is worth nothing and there is no device to retry, so `Bonfire.Notify.Deliveries` broadcasts it there and then rather than queuing a job. A client that is not connected simply does not hear it.

A connected client listens on the person's own feeds (`Bonfire.UI.Common.NotificationLive` on the notifications feed, the SSE stream on that and the inbox), so that is where it goes: the inbox for a direct message, the notifications feed for everything else.

# `deliver`

Broadcasts one notification to the feed this person's connected clients listen on.

Sent already worded, in the language `Bonfire.Notify.Deliveries` assembled it in, as the fields a connected client shows (`Bonfire.UI.Common.Notifications.notification_fields/1` passes these through). `verb` stays out, since a message carrying one is taken for parts still to be put into words.

# `target`

Nothing to re-read: a connection is not stored, so there is no target to go stale between fan-out and delivery.

# `targets`

Each person as their own target, with no query: where they are listening is on the recipient the fan-out already loaded (`Bonfire.Notify.Recipients` loads their character), which `Bonfire.Notify.Deliveries` hands to `deliver/3`.

The verb is not used: a connection has no switches of its own, so the person's settings, already asked by the fan-out, are all there is.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
