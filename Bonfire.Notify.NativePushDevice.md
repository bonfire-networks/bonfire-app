# `Bonfire.Notify.NativePushDevice`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/data/native_push_device.ex#L1)

The native half of `Bonfire.Notify.PushDevice`: its changeset and its vocabulary.

Native devices are rows in the one device table, so there is no schema here. What is here is what native has that web does not: a gateway to name (`apns` or `fcm`), and a device token where web has an endpoint URL. Clients speak of a `token` and a `platform`, so this module is also where those names meet the shared columns.

Two changesets over one schema rather than one branching on `provider`, because each transport can then require exactly what it needs and report errors in its own terms.

# `changeset`

A changeset for a native push device, in native vocabulary.

Takes `token` and `platform` as a client sends them: the token is the device's `address`, and a declared platform is its `device_agent`, since a native HTTP client often sends no User-Agent header and then its own word for itself is all there is.

Nothing here says whose device it is. Ownership lives on `Bonfire.Notify.UserPushSubscription`, one link per person, which is what lets two accounts share a phone instead of taking it from each other.

# `find_or_create`

Finds or creates a device row by its token, within its gateway.

A second account registering the same phone finds the row rather than taking it over, and gets a link of its own.

A gateway we don't know goes straight to the changeset, which is where a client's typo belongs: looking it up first would pin an unknown value into a query over an enum column and raise.

# `providers`

The native push gateways we can send through.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
