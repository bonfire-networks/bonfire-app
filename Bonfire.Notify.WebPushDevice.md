# `Bonfire.Notify.WebPushDevice`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/data/web_push_device.ex#L1)

The web half of `Bonfire.Notify.PushDevice`: its changeset, its vocabulary, and the shape ExNudge sends to.

Web devices are rows in the one device table, so there is no schema here. What is here is what web has that native does not: an endpoint URL where native has a device token, and the RFC 8291 encryption keys the browser generated, which the push service never sees and which a native gateway has no counterpart for.

Two changesets over one schema rather than one branching on `provider`, because each transport can then require exactly what it needs and report errors in its own terms.

# `changeset`

A changeset for a Web Push device.

Nothing here says whose browser it is. Ownership lives on `Bonfire.Notify.UserPushSubscription`, one link per person, which is what lets two accounts logged into one browser both receive their own notifications.

# `find_or_create`

Finds or creates a Web Push device row by its endpoint, refreshing whatever it sent with it.

A provider this channel doesn't claim goes straight to the changeset, which is where a caller's mistake belongs: looking it up first would pin an unknown value into a query over an enum column and raise.

# `get_by_endpoint`

A Web Push device row by the endpoint its browser knows it as, whichever client registered it.

Across both providers, because an endpoint is the one thing the browser can tell us about itself and it does not know which of our paths it was registered through.

# `parse_subscription_data`

Parses browser subscription data into device attrs, plus any link attrs that came with it.

Accepts both shapes we receive: the browser's own (`endpoint` and `keys`), and the Mastodon API's, which nests that under `subscription` and sends `alerts`/`policy` alongside for the person's link.

# `provider`

What a browser subscribing through our own app is, and the default for anything that doesn't say.

# `providers`

The providers this channel delivers to, both of them Web Push endpoints.

`web` is a client of ours: a browser, an installed PWA, our desktop or mobile app. `web_masto` is a Mastodon client, which is reached in exactly the same way (same endpoint, same encryption, same send) and differs only in the shape of payload it can read, which `Bonfire.Notify.API.MastoPushAdapter` builds. Keeping that as a provider rather than a column of its own means the one thing that can never differ between two people sharing an endpoint is stored once, where the endpoint is.

# `to_ex_nudge_subscription`

Converts a device row into what ExNudge sends to.

Takes the recipient's id for the metadata, since a delivery is always on behalf of one person even when the browser is shared.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
