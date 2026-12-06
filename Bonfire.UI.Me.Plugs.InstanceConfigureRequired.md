# `Bonfire.UI.Me.Plugs.InstanceConfigureRequired`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/plugs/instance_configure_required.ex#L1)

Halts unless the current account may configure the instance (`Bonfire.Common.Settings.can_configure_instance?/1`, the check for instance settings pages and actions; a save checks each key's own verb instead).

With `as_guest: true` the request then carries on as a visitor: the signed-in user and account are taken out of the request's assigns (the session keeps them), so the page and its root layout render as a guest sees them, with the instance's look rather than the admin's own, in the visitor's language. The site design preview uses it.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
