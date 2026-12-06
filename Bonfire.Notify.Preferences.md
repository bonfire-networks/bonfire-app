# `Bonfire.Notify.Preferences`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/preferences.ex#L1)

Whether a person wants to be told about something, on a given channel.

The one place that answers it, so the fan-out asks a question rather than reading settings keys. Preferences are per notification category and per channel, the same categories a person sees switches for; older coarse keys are read as a fallback, so nobody's existing choice is lost while the switches catch up.

Reading takes the recipient's loaded settings, so `Bonfire.Notify.Recipients` preloads both the user's and their account's: reading one without the other is how account-scope preferences are silently ignored today.

# `category`

Which preference key a verb is filtered by, from config, or nil for a verb that names none.

Coarse keys are what the current settings hold, one per group of verbs rather than one per verb, so the mapping is declared rather than written here, and it goes away with the keys it serves.

# `digest_categories`

The notification categories this person leaves to the email digest: those with a row whose Email setting is unset (Digest), neither Instant (`true`, already emailed as it happened, including through the old email switch) nor Off (`false`).

As category keys, which is what the notifications feed's `notification_categories:` filter takes, so the digest selects exactly what the switches say.

# `email_timing`

When this person is emailed about this kind of notification: `:instant` (as it happens), `:digest` (the default, left unset) or `:off`.

One read of the category's Email setting, so fan-out learns both whether to email now and whether to queue the digest from it.

# `enabled?`

Whether to deliver an activity of this verb to this person on this channel.

Keyed by **notification category** and channel, `[:notifications, <channel>, <category>]`, with `:other` as the catch-all for a verb no category covers. Defaults to true, since these are opt-out.

The channel in the key is the switch a person sees, not the delivery channel asked about: every push channel (`:web_push`, `:native_push`) follows the one `:push` switch, as declared in this module's `channels` config.

Categories rather than verbs because a category is what a person is shown and switches: the same key that decides whether a kind appears in their notifications feed (`[:notifications, :centre, <category>]`) decides whether it is pushed, so one row in the UI is one setting per channel.

A category is not a verb and is not derivable from one: which grouping a notification belongs to can depend on the object as well (a direct message is a `create` of a `Message`, which is why `Bonfire.Notify.Content` overrides the verb by object type) and on the recipient's own relation to it (a mention is a tag pointing at *them*). So `Bonfire.Social.Notifications` is asked rather than copied here, since it owns both what each category covers and how exact that answer is, and this reads whatever it is told. Anything no category covers falls to the catch-all rather than getting a key of its own.

A person who has never touched these switches still has their old coarse ones honoured: those hold one key per group of verbs (`[:push_notifications, :likes]` and friends), so they are read as a fallback rather than migrated, and a new choice takes precedence over the old one.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
