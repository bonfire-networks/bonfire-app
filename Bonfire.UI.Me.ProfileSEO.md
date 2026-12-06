# `Bonfire.UI.Me.ProfileSEO`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/views/profile/profile_seo.ex#L1)

Builds meaningful page metadata (title, description, image) for user/character
profile pages, so that sharing a profile to X, Mastodon, Slack, etc. shows the
person's name, bio and picture instead of the generic instance defaults.

Used by the `SEO.*.Build` protocol implementations in `profile_seo_impls.ex`.

# `description`

Profile bio as plain, truncated text, or a sensible fallback describing the profile.

# `image`

Absolute URL of the user's banner image (or avatar if no banner is set).

# `title`

Profile title, eg. `Jane Doe (@jane@instance)`, falling back to the username.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
