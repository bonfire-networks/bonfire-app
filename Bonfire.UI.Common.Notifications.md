# `Bonfire.UI.Common.Notifications`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/notifications.ex#L1)

# `assign_notification`

Hands a notification to the component that shows it, and to the hook that may turn it into an OS notification.

Both go to `Bonfire.UI.Common.NotificationLive` rather than to this LiveView's own assigns, because it owns both decisions: whether an in-page toast is this person's notification or a duplicate of one the service worker is already showing, and whether the browser can show anything at all. It is also the only place that knows, since push works per device and a socket learns that from its own hook.

# `client_push_active`

Whether the browser said push was working here, from the params it carries on connect.

`true`, `false`, or `nil` for "it has not said yet", which is not the same as `false` and must stay tellable apart: the first is a device whose notifications arrive without a page open, the second is a device that needs the page to show them, and the third is a first visit, where showing a notification twice is a smaller harm than showing it never. Written by the notification hook into `bonfire:push:active` (see `assets/js/local_storage_params.js`).

# `handle_event`

# `handle_info`

A notification for whoever is here, either as fields to word or as words already.

The live path sends fields (`Bonfire.Social.Activities.describe_parts/1`), since the process that published knows what happened but not what language each recipient reads, so the wording happens here, once per person who is there to see it. A caller with a sentence of its own, like an admin announcement, sends that instead and it is passed through.

# `notification_fields`

The fields a notification is shown from, whichever way it arrived.

Everything that consumes a notification broadcast needs the same two steps, and there is more than one of them (a LiveView here, the SSE stream in `bonfire_notify`), so they happen once here rather than once each.

# `notify_broadcast`

# `notify_broadcast`

# `notify_me`

# `receive_flash`

# `receive_notification`

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
