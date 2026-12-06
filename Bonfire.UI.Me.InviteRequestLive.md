# `Bonfire.UI.Me.InviteRequestLive`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/components/about/invite_request_live.ex#L1)

How a guest gets an account on an instance that has closed open sign-ups: its external sign-up page if there is one (such as a Ghost site), else its contact address for invite requests. The guest Sign up action reads it (`Bonfire.UI.Common.GuestAuthActionsLive`).

# `action`

The action's `{link, label}`, or nil when the instance has set neither an external sign-up page nor a contact address.

# `email`

The address set for invite requests, if any.

# `href`

The mail link that writes to `email`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
