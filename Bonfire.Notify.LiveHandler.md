# `Bonfire.Notify.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/live_handler.ex#L1)

The events any page can raise for this extension: composing and sending an admin announcement.

Everything about push subscriptions lives with `Bonfire.Notify.Settings.PushNotificationsLive` instead, because it is what holds the state those events change (which devices someone has, whether *this* browser is subscribed, what permission it reports). This module used to carry a second copy of that surface, `subscribe`, `unsubscribe`, `test_notification`, `remove_subscription` and `refresh_subscriptions`, for a component that was never mounted; a handler here would have had to push that state into every host page's assigns.

# `handle_event`

Handles the events of this extension, told apart by the first argument.

## "send_test_digest"

"Send me a test digest", for instance admins: their own digest, now, covering the last 30 days so there is plenty to look at. It does not touch the schedule. Checked here as well as by the button being shown only to admins, since an event can be sent without its button.

## "set_email_digest"

The "Email digest" dropdown: saves it as any setting is saved (on the account, since the digest is one email per account), then moves this account's waiting digest to its new due time, or cancels it for Never. Not at instance scope, where it sets the default for everyone rather than the admin's own schedule.

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
