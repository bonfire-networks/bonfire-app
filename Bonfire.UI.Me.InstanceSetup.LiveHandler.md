# `Bonfire.UI.Me.InstanceSetup.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/live_handlers/instance_setup_live_handler.ex#L1)

The events of the three pages that set up a new instance: saves the first (`Bonfire.UI.Me.InstanceSetupLive`), switches what the second shows (`Bonfire.UI.Me.InstanceSetupPagesLive`), and sends the test email and makes the invite link of the last (`Bonfire.UI.Me.InstanceSetupInviteLive`).

The first has its own `save` event rather than `Bonfire.Common.Settings:set`, which stays on the page after saving: the four choices go in one `Settings.set/2`, so a refused one saves none of them.

# `handle_async`

The result of sending the test email, passed on by `Bonfire.UI.Me.InstanceSetupInviteLive`.

# `handle_event`

# `offer?`

Whether to take this person to the setup page: the instance is a new one (`Bonfire.Me.Users` marks it when its first user is created), nobody has saved or skipped the page yet, and they can configure the instance.

# `show_visitors`

The `:handle_event` hook of the first two pages: runs what saves a choice as it is made (a colour, a widget), then clears the saved pages visitors are served. Continue and Skip do so too, but the page can also be left with Back or by closing it.

An uploaded image is saved by its own component, see `Bonfire.UI.Me.InstanceSetupLookLive.set_image/5`.

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
