# `Bonfire.Notify.NativePush`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/native_push.ex#L1)

Registers and manages native APNs/FCM push devices.

Also the native delivery channel: `configured?/0`, `targets/2`, `target/2` and `deliver/3` implement `Bonfire.Notify.Channel` for one recipient and one device at a time, which is what a delivery job asks for.

Every query here is scoped to the native gateways, because a person's links point at whatever devices they have registered and a browser's endpoint is not ours to send to.

# `configured?`

Returns whether a native push adapter is configured.

# `deliver`

Sends one notification's content to one device, and records what came back.

A token the gateway has rejected as gone is deactivated and cancelled, since it will never work again; anything else is worth another attempt. An instance with no native adapter configured cancels rather than erroring, because no amount of retrying configures one.

# `list_devices`

Lists a user's active native devices, as their own subscriptions to them.

# `register`

Registers a native push device for a user.

Finds or creates the device row by its token, then links this user to it. Two accounts on one phone get one device row and a link each, so registering can never take the device away from whoever registered it first.

# `remove_device`

Removes a user's subscription to a device, leaving the device for anyone else who uses it.

# `target`

Re-reads one subscription at delivery time, as this person's link to the device.

The link rather than the device row, because a phone can be shared: delivering to the device alone would hand someone else's notification to whoever is logged in now. A device that was deregistered, or that a rejected send marked inactive, is simply not found.

# `targets`

Every active device these people have that will take this kind of notification, in one query.

Two things on the link can narrow it, both already loaded with the row: a subscription whose policy is `none` takes nothing at all, and one registered through the Mastodon API takes only the types that client asked for, which is that API's own rule and lives with it. A subscription from anywhere else carries no such map, so the person's settings alone decide.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
