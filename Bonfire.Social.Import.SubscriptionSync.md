# `Bonfire.Social.Import.SubscriptionSync`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/import/subscription_sync.ex#L1)

The job that fetches one kept link again (`Bonfire.Social.Import.Subscriptions.sync/1`), queued by `Bonfire.Social.Import.SubscriptionsTick` for each subscription that is due, on the `import` queue.

A subscription already waiting or running is not queued twice. A subscription that was deleted since is skipped. A sync that fails is not retried: the subscription's next fetch is one interval after, as for one that worked.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
