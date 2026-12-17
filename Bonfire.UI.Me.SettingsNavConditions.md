# `Bonfire.UI.Me.SettingsNavConditions`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/components/settings/nav_sidebar/settings_nav_conditions.ex#L1)

The viewer checks that link pages name with `if:` (see `Bonfire.Common.Settings.declare_settings_category/2`), the ones the hand-written settings sidebars put in each link's `:if`. The registry holds data only, so a declaration names one of these and `Bonfire.UI.Me.SettingsViewLive.nav_items/3` calls it with the viewer's context. Each returns a boolean: anything else hides the link.

Also declares the links to pages outside this umbrella's path deps (FASP), which have no module here to declare them.

# `allowlist_only?`

Whether the instance federates only with an allow-list.

# `allowlist_only_user?`

Whether the viewer federates only with an allow-list, for their Federation allowlist.

# `dev?`

Whether this is a dev build, for Icons.

# `experimental?`

Whether the viewer tries experimental features, for Extra settings.

# `fasp?`

Whether FASP is on, for its services pages.

# `federating?`

Whether the instance federates.

# `federating_user?`

Whether the viewer federates, for their Federation status.

# `shared_user?`

Whether the viewer is an organisation profile (a user carrying the shared_user mixin), for Team Profile.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
