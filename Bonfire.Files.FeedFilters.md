# `Bonfire.Files.FeedFilters`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/feed_filters.ex#L1)

Narrows a feed by the media its activities carry: `media_types` keeps what has any of these types, `exclude_media_types` leaves it out, and `"*"` means any media at all.

Lives here rather than in the feed loader because media are this extension's: its schema, its attachments, and the join that reaches them. `bonfire_social` holds this extension only as an optional dependency, so a feed query naming `Bonfire.Files.Media` directly was a compile-time reach into something that may not be installed. The keys are declared as fields on `Bonfire.Social.FeedFilters` from this extension's config, and this module applies them; `Bonfire.Common.FeedFilterModule` explains why the two halves live where they do.

A media type matches by prefix, so `image` covers `image/png`, and `link` stands for the kinds of thing a link preview is stored as. `"attachment"` means media a client shows as an attachment: any media that is not a link preview, by its type or by an HTML `content_type` (Mastodon's `only_media`).

# `join_media`

Joins the media an activity carries, as the `media` binding: those attached to its object (through `files`) and an activity whose object is itself a media.

`:inner` keeps only activities with some; anything else keeps every activity, with `media` null where there is none.

# `maybe_proload_media`

Joins the media an activity carries, directly or through its attachments, and loads them on the activity.

# `media_condition`

The condition `media_types` or `exclude_media_types` puts on the media an activity carries, as a `dynamic` on a `media` binding, or `nil` when the types are not recognised.

Usable on the `media` binding of a feed query, or of any query rooted at `Bonfire.Files.Media` with `as: :media`, such as one picking the newest media of a type.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
