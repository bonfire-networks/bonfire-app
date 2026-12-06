# `Bonfire.Notify`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/notify.ex#L1)

The extension itself: what it declares, and the VAPID keys web push needs.

Sending is not here. Who to notify is `Bonfire.Notify.FanOut`, what a notification says is
`Bonfire.Notify.Content`, where it goes is a `Bonfire.Notify.Channel`, and the deliveries are
`Bonfire.Notify.Worker`'s.

# `declared_extension`

# `enabled?`

# `maybe_generate_keys`

Generates VAPID keys for web push notifications if none are configured.

Called after `Bonfire.Common.Settings.LoadInstanceConfig` completes (via telemetry hook),
so DB-stored keys are already loaded into OTP config before we check.
Generated keys are persisted to instance settings so they survive restarts.

# `maybe_set_vapid_subject`

Names this instance as the sender of its web pushes, unless something already does.

The VAPID `sub` claim is how a push service reaches whoever is sending (RFC 8292), so it has to be this instance: an operator who sets `WEB_PUSH_SUBJECT` (usually a `mailto:`) is kept, and otherwise the instance's own URL is used. Runs once the endpoint config is loaded, since that is when the URL is knowable.

Not persisted, unlike the keys: it is derived from the instance's URL, so a stored copy would go stale the moment a domain changed, while working it out each boot fixes itself.

# `start`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
