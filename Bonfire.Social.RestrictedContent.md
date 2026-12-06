# `Bonfire.Social.RestrictedContent`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/restricted_content.ex#L1)

What someone who may find an object but not read it (the `discover` role: `:see` without `:read`) is shown of it, wherever it is shown: its name and summary, and of its media only the one flagged as its primary image (a cover), never its body or other media, whatever its type; and why the rest isn't shown. The web's card (`Bonfire.UI.Social.RestrictedContentLive`) and the API's statuses (`Bonfire.API.MastoCompat.Mappers.Status`) both take it from here, so neither shows more than the other.

The wording is the instance's (Settings > Instance > Restricted content screen), stored under the card's module as it has been.

# `call_to_action`

The instance's call to action, when it has enabled its restricted content screen and set a link: `%{label:, url:}`, else `nil`.

# `enabled?`

Whether the instance shows its full restricted content screen instead of the standard permission error. Opt-in: only an explicit `modularity: true` (or `:enabled`) turns it on, unset means off, unlike the usual modularity semantics. A boot-time default would be clobbered by, or clobber, flavour config, so no default is written anywhere.

# `preview`

What may be shown of `object` (in `activity`) to someone who may not read it: `%{name:, summary:, primary_image:}`, each `nil` when it has none.

# `redact_unreadable`

The feed `items` (activities, or edges holding one as `:activity`) as `current_user` may be shown them: each whose object they may not read keeps its author, date and link, and its content is what the web's card shows (`preview/2`, with `why_not_shown/2` and the instance's `call_to_action/1` as its body), with its cover as its only media. Every API reads its feeds through this, so neither the GraphQL API nor the Mastodon one built on it shows more than the web.

# `restricted?`

Whether this activity was redacted by `redact_unreadable/2` (its viewer may not read its object).

# `setting`

One of the configured copy fields, treating unset or empty as `default`

# `unreadable_ids`

The objects, of these ids, `current_user` may see but not read: what the API shows as the web's closed card. One query for them all, as the web loads a page's boundaries (`Bonfire.Boundaries.boundaries_on_objects/2`).

# `why_not_shown`

Why it isn't shown: the instance's configured title when it has enabled its restricted content screen (eg. "Upgrade to read"), else the group that keeps it to its members, else plainly. No noun for the object, which is shown around it, and whose gender would change the sentence in many languages.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
