# `Bonfire.Social.Import.SubscriptionsTick`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/import/subscriptions_tick.ex#L1)

Wakes up when a kept link is due to be fetched again (see `Bonfire.Common.ObanTick`): `run_due/0` queues one `Bonfire.Social.Import.SubscriptionSync` job for each subscription that is due, and the next tick is one smallest interval in use from then, so each sync is at most that late. Creating a subscription, or changing its interval, moves the tick earlier when the subscription is due sooner. Run daily by `Oban.Plugins.Cron` as well, which restarts the chain if it was lost.

Limitation: the tick waits one smallest interval, so a subscription with a longer interval is looked at, and left, at each tick.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
