# `Bonfire.UI.Console.PurgeWorker`
[🔗](https://github.com/bonfire-networks/bonfire_ui_console/blob/main/lib/purge_worker.ex#L1)

Everything about *when* the console gets disarmed.

Two triggers, distinguished by arity:

  * `run/0` — `Bonfire.Common.StartupTask`, once per boot. Unarmed (no token, malformed, or already expired) it purges straight away, so an instance that merely *ships* the extension carries nothing usable in memory. Armed, it schedules the purge for the instant embedded in the token.

  * `perform/1` — `Oban.Worker`, at that instant. Purges, which is what makes an open session die at expiry rather than merely being refused on the next mount.

It also triggers the purge from here, rather than from something that gets purged: `Bonfire.UI.Console.Gate` is one of the targets, so anything running from there would be killing its own caller part-way through the list.

Nothing is persisted between boots: the token is re-read and the schedule re-derived every time, so a restart cannot extend a window, and a changed token takes effect immediately. Oban is used for visibility and cancellability in the dashboard at `/admin/system/oban`, not for durability.

# `perform`

At expiry: purge.

Idempotent — purging modules that are already gone is a no-op, so a retry or a duplicate job costs nothing.

# `purge`

Disarms this instance by purging everything in `Bonfire.UI.Console.Gate.purge_targets/0`.

With `Gate` itself among the targets, a second run has nothing left to ask and nothing left to purge.

# `purge_when_gone`

Purges once `pid` has gone, so revoking from inside a session doesn't take down the page meant to show the outcome.

The shell is linked to the LiveView that started it, so purging inline kills the caller mid-click and the admin gets a crash and a reconnect instead of an answer. Waiting for that LiveView to navigate away is cosmetic; the timeout is not, since a session that never closes must not hold the grant open.

Has to live here rather than in `Bonfire.UI.Console.Terminal`, even though that is what calls it: the spawned process runs whichever module defines this closure, and `Terminal` is purged second, before the terminal dependencies. A waiter defined there would be killed part-way through its own purge, leaving the shell alive.

# `run`

At boot: schedule the purge if armed, otherwise purge now.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
