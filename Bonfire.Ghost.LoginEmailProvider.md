# `Bonfire.Ghost.LoginEmailProvider`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/login_email_provider.ex#L1)

Adapter implementing `Bonfire.Me.LoginEmailProvider` for Ghost CMS.

Auto-discovered at startup via `Bonfire.Common.ExtensionBehaviour`. Called
from `Bonfire.UI.Me.ForgotPasswordController.create/2` when an unknown email
is submitted so that a Ghost member with an active tier can seamlessly log in
— the local account+user+circles are provisioned on the fly and then the
standard magic-link flow picks them up.

Ghost *staff* (owner/admin/editor/author/contributor) are a separate Ghost entity:
they don't appear in the Members API and Ghost emits no webhooks for them. A person
can also be both a member and staff user, so staff is checked before provisioning an
allowed member; this prevents an account-only member fork from hiding the linked
author profile. Staff bypass the `required_tier` gate — they're the site's own team
and have no tiers to gate on.

Established accounts always get their magic link without Ghost being consulted. The controller only invokes `reconcile_account/2` for a profileless account, allowing a known external identity to repair an empty fork before the link is issued. The tier gate remains enforced on every path that can create an account, in `Bonfire.Ghost.Sync.Members.provision_from_ghost_member/2`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
