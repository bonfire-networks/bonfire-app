# `Bonfire.Notify.PushDevice`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/data/push_device.ex#L1)

One device we can reach, whatever the transport.

A device, not a subscription: a subscription is a person's relationship to a device, which is `Bonfire.Notify.UserPushSubscription`. Keeping the two apart is what lets a browser or a phone be shared, with a link per account, and it is why registering a device cannot take it away from whoever registered it first.

Two transports live here, and `provider` says which, at the grain of "what is listening": `web` and `web_masto` are Web Push endpoints, `apns` and `fcm` are the native gateways. Only one field in each transport's addressing was ever the address, so there is one `address` (a push endpoint URL, or a device token) under one unique index. `auth_key` and `p256dh_key` are RFC 8291 encryption material and belong to the Web Push providers alone, which a check constraint enforces: APNs and FCM carry the payload to themselves in the clear.

What each transport needs on top of this lives with that transport, in `Bonfire.Notify.WebPushDevice` and `Bonfire.Notify.NativePushDevice`: a changeset asking for the fields it actually requires, and its own vocabulary. Everything both of them do is here.

Whether a device still works (`active`, `last_status`, `last_used_at`, `last_error`) is written by whichever channel last tried to reach it, which is what lets the settings UI say a device stopped working rather than showing a dead one as healthy.

# `client_hint`

A guess at what kind of client a Web Push endpoint belongs to, for display only.

What the endpoint's host actually identifies is the **push service** that issued it, and what that implies about the client is approximate, because a service spans browsers and platforms: Google's FCM serves Chrome on any operating system as well as Android apps, and Apple's serves Safari and iOS. Hence "Chrome or Android" rather than a claim to know which, and hence a hint rather than an answer. Where a device said what it is (`device_name`, `device_agent`) that is better evidence and `label/1` prefers it.

Beside `platform/1` rather than in the panel that shows it, since reading a stored row is the same job wherever it is rendered, and the settings page, the preferences panel and the API would otherwise each have their own guess.

    iex> Bonfire.Notify.PushDevice.client_hint("https://fcm.googleapis.com/fcm/send/abc")
    "Chrome or Android"

    iex> Bonfire.Notify.PushDevice.client_hint("https://updates.push.services.mozilla.com/wpush/v2/abc")
    "Firefox"

    iex> Bonfire.Notify.PushDevice.client_hint(nil)
    "Browser"

# `find_or_create`

Finds or creates a device by address, through the given transport's changeset.

Finding rather than always inserting is what keeps a shared device one row: two accounts registering the same browser or the same phone get one row here and a link each. Re-running the changeset over the row that was found is what picks up a rotated key or a renamed device.

# `get_by_address`

Finds a device by its address, within its transport.

Takes the transport as one of the enum's atoms, not as whatever a client sent: an unknown provider pinned into the query would raise, where a client's typo deserves a changeset error. Each transport module resolves its own names before asking.

# `known_provider`

Resolves whatever a client called its provider to one of the ones a channel claims, or nil.

Anything that queries on `provider` needs this first, since an unknown value pinned into a query over an enum column raises rather than finding nothing, and a client's typo deserves a changeset error instead. Each channel passes its own list, so neither can accidentally claim the other's rows.

# `label`

What to call a device in a list of someone's devices.

What the client called itself wins, since a person who named their phone "Work iPhone" has said the most useful thing anyone can say about it. Failing that, what can be worked out: which browser issued a Web Push endpoint, or which platform a native client declared. Failing both, the transport, which is at least true.

    iex> Bonfire.Notify.PushDevice.label(%Bonfire.Notify.PushDevice{device_name: "Work iPhone"})
    "Work iPhone"

    iex> Bonfire.Notify.PushDevice.label(%Bonfire.Notify.PushDevice{provider: :web, address: "https://push.apple.com/abc"})
    "Safari or iOS"

    iex> Bonfire.Notify.PushDevice.label(%Bonfire.Notify.PushDevice{provider: :web, address: "https://push.example.test/abc"})
    "Browser"

    iex> Bonfire.Notify.PushDevice.label(%Bonfire.Notify.PushDevice{provider: :apns, device_agent: "ios"})
    "ios"

# `mark_status`

Records what happened to a device: delivered, gone, or failed.

One copy for every transport, since after the merge there is one row shape to write to. A device the push service says is gone is deactivated rather than deleted, so the row survives long enough for the settings UI to explain why it stopped working, and a prune can clear it later.

# `platform`

What platform a device is, as far as we can tell, for display only.

Reads `device_agent`, which holds either a User-Agent header or the client's own word for its platform. A better parser here improves every existing row, which a guess stored at subscribe time could not.

Nothing decides anything on this: what varies by device is the transport, and an iPhone running our PWA (web push) and one running the native app (APNs) differ by `provider`, not by a platform label.

    iex> Bonfire.Notify.PushDevice.platform("Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X)")
    "ios"

    iex> Bonfire.Notify.PushDevice.platform("ios")
    "ios"

    iex> Bonfire.Notify.PushDevice.platform("Mozilla/5.0 (X11; Linux x86_64)")
    "linux"

    iex> Bonfire.Notify.PushDevice.platform(nil)
    nil

# `shared_cast`

The fields every transport writes, for either transport's changeset to cast.

`provider`, the address and the encryption keys are left out: each transport knows its own gateway, builds its address from what its clients send, and either has keys or must not have them.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
