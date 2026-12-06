# `Bonfire.Social.Notifications`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/notifications.ex#L1)

Notification categories, and the per-user preferences that filter them.

A category is one kind of thing you get notified about ("Likes", "Replies"), declared in config
with the activity types it covers. One declaration feeds both notification-centre surfaces: the
category tabs and the "Notify me about" switches.

This lives in a context rather than in the UI because the notifications feed is not the only
reader. The Mastodon API builds its own filter map (`Bonfire.Social.API.GraphQLMasto.Notifications`),
the unseen badge counts rows directly, and the digest and fan-out worker ask the same questions,
so a resolution that sat in a LiveView would make one preference behave differently per surface.

# `about_id`

Whose notification this is about, which `phrase_for/3` compares with the reader to choose between "replied to you" and "replied to a discussion". For a reply, the author of the post it answers, and otherwise its object.

Reads the reply from the activity, or else from the object, since a feed row can carry it on either. Needs `replied: [reply_to: :created]` loaded to recognise a reply.

## Examples

    iex> about_id(%{object_id: "post", replied: %{reply_to: %{created: %{creator_id: "bob"}}}})
    "bob"

    iex> about_id(%{object_id: "post"}, %{replied: %{reply_to: %{created: %{creator_id: "bob"}}}})
    "bob"

    iex> about_id(%{object_id: "alice"})
    "alice"

# `activity_types_for`

The activity types a category covers, defaulting to the verb its key names.

Only a category's verbs: what it selects in a feed is `query_filters_for/2`, which starts from these when a category declares no filters of its own.

# `aggregate?`

Whether several of these collapse into one row ("A, B and 1 other") rather than getting a row each.

Declared per category, since it is a property of the kind: a hundred likes are one thing that happened to you, a hundred replies are a hundred.

# `aggregated_categories`

The categories that collapse into one row (`aggregate: true`), for what groups them: the feed by their activity types, a Mastodon client by their types.

# `audience?`

Whether this names an audience (who is behind a row) rather than a category.

# `audience_condition`

Whether the row bound as `:activity` is from this audience, for the person reading: the condition the feed, the Hidden chip, delivery and the messages list all hide by.

Messages included, which a feed's filters leave out by default (`FeedLoader.skip_types_default/0`), so one switch hides an audience's notifications and messages alike.

# `audience_filters`

What an audience selects, for the person reading: its `filters:` with its `parameterized:` resolved for them (`:my_followed` becomes their followed circle).

# `audience_key`

The settings key a person's choice for an audience is stored at: `:accept` or `:hide`.

# `audience_view?`

Whether a category is a view of audiences (the Hidden chip) rather than a kind of notification, so what treats categories as kinds (the Mastodon list's exclusions, Other, the preference rows) leaves it out.

# `audiences`

The audiences a person can hide notifications from (`audiences:` beside the categories), each a set of feed filters on who is behind a row.

# `categories`

Notification categories in display order, from config.

Each entry may declare the `activity_types` it covers (defaulting to the verb its key names), a
plural `name_pluralized` and `icon` for surfaces that show it, `path_aliases` for its URLs, and
where it appears: `chip` and `row` are `true`, `false`, or `:unimplemented` for a category
nothing honours yet, which then shows only behind the `:show_unimplemented` flag.

# `categories_shown`

Categories shown on a surface (`:chip` or `:row`), in display order.

# `category`

One category by key, or nil. Also takes `{key, category}` as `categories_shown/1` gives it, and returns that category without reading config again, so a caller already holding one can pass it to any function here that takes a key.

# `category_for`

Which category covers this experience, or nil if none declares it.

The inverse of `experiences_for/1`, so one declaration answers both directions. Exact, unlike guessing from the stored verb, which cannot tell a mention from any other post reaching your feed, nor asking to follow from asking to quote: it is told what the activity was for the person being notified.

Answers nil rather than `other` for anything undeclared, so the caller decides: a preference reads its catch-all switch, while a chip has nothing to show. That is also what lets an experience arrive that no category has been written for yet.

# `category_key`

The key, whether given the key or `{key, category}`.

# `description_for`

What a category covers, in a sentence, as it declares it (translated here, as `phrase_for/3` does, since config holds the msgid). `nil` when it declares none. Takes the key or `{key, category}` (`category/1`).

# `exclude_hidden_audiences`

Applies this person's hidden audiences to a set of feed filters, as `exclude_hidden_categories/2` does their hidden categories: once, where a notifications read resolves its preset. Untouched for any other feed, a reader with no user, or `include_hidden: true` (which is how the Mastodon adapter keeps its own semantics).

# `exclude_hidden_categories`

Applies this user's hidden categories to a set of feed filters, for any reader of the feed.

Called once, where a notifications read resolves its preset (`FeedLoader`), so the LiveView, the GraphQL API and anything else answer the same way. 
Filters come back untouched for any other feed, for a reader with no user, and when the caller passes `include_hidden: true`, which is how the Mastodon adapter keeps its own semantics (kinds are per request there, nothing stored). 
Types the caller named explicitly outrank the preference, and a caller's own exclusions are added to rather than replaced.

# `experiences_for`

The experiences a category covers, defaulting to the one its key names.

What `Bonfire.Social.Activities.experienced_as/2` answers, rather than what a query can select: the same stored `:create` row is a mention to the person it names and nothing in particular to somebody who got it through a circle. A category usually covers one, and covers several where a distinction matters to a reader but not to a preference (a reply and a response).

# `hidden_audiences`

The audiences this person hides notifications and messages from.

# `hidden_categories`

The categories this user switched off, as a feed `exclude_notification_categories` value, so each is hidden as exactly what its chip shows (`query_filters_for/2`) rather than as its verbs.

Only rows that are wired are consulted, so an `:unimplemented` row never contributes a filter term.

`showing` is what the reader asked for explicitly (a category's own chip, an API query naming types), and outranks the switches, since that view is the way back to a category the feed hides: a category whose verbs the reader asked for is not hidden.

# `hidden_from`

Which of these people hide this activity, by the audiences they chose not to hear from: the ids of those it shouldn't be pushed or emailed to. One query for all of them, built from the same audience filters the feed and the Hidden chip use, so delivery can't disagree with what they see.

Only people who hide something are asked about. An audience with nothing relative to the reader (no `parameterized:`, like "Accounts new to this server") is one condition shared by everyone who hides it; the others are one per person, resolved for them.

# `hidden_from_centre?`

Whether this user switched a category out of their notifications feed.

# `icon_class_for`

The colour a surface gives that icon, as the category declares it, else the neutral one.

Declared rather than written into each template, so a kind looks the same wherever it appears, and most kinds declare nothing because most are not worth colouring. A class named only here has to appear in the `@source inline(...)` list in `bonfire_ui_common/assets/css/app.css` if it is used nowhere else, since Tailwind scans templates and `*_live.ex` and never reads config.

# `icon_for`

The icon for an experience: what its category declares, else the verb the category's key names, else the verb the experience itself names.

One resolution for the chip bar and the notification rows, so a kind cannot be a fire in one place and a heart in the other. Nothing is declared here: the icons live on the categories (`Bonfire.Social.RuntimeConfig`) and on the verbs (`Bonfire.Boundaries.RuntimeConfig`).

# `implemented?`

Whether a category's surface is wired, rather than declared to show its shape.

# `label_for`

A category's plural label: what it declares, else the verb's own (singular) name, else its key. Takes the key or `{key, category}` (`category/1`).

# `masto_type_for`

What a Mastodon client calls this experience, or nil for something its vocabulary has no name for.

Declared per category, since that is the grouping Mastodon's types line up with, and several of ours share one of theirs: a reply and a mention are both `mention` to a client, a like and an emoji reaction are both `favourite`. A category covering kinds that Mastodon names apart declares a map by experience instead, the way `phrases:` does. An experience no category claims is named by the `masto_unclaimed` config beside the categories.

# `masto_types`

Every Mastodon type the categories declare, once each: what a Mastodon client can be shown, and what its lists select when it names no `types[]`.

# `masto_types_of`

Every Mastodon type a category declares, whether one for the category or one per experience. Takes the key or `{key, category}` (`category/1`).

# `maybe_filter`

Categories as conditions on a feed query: `notification_categories` keeps rows any of them selects, `exclude_notification_categories` keeps rows none of them does.

Each category is what `query_filters_for/2` says it selects, so a switch hides exactly what its chip shows and the Mastodon API's type filters agree with both.

# `own_condition?`

Whether a category declares a condition of its own (filters or activity types). Latest doesn't: what it shows is decided by the other categories' "Show in Latest" switches.

# `phrase_for`

What a row says happened: "liked your activity", "mentioned you", "requested to follow you".

Declared by the category that covers the experience, so one sentence serves the notification row, a push body and a digest line. `nil` for a kind with no phrase, and the caller shows the plain word instead ("alice wrote").

`object_id`, `current_user_id` and `subject_id` decide between the wordings of a kind like `%{for_object: "followed you", for_subject: "You are now following", other: "followed"}`, which is the only thing the wording turns on beyond the kind itself. A caller that has already decided what the reader is to it passes that instead, as `phrase_for(experience, :subject | :object | :other)`.

Translated here rather than where it was declared: `config/0` runs at boot under the default locale, so what it holds is the msgid.

## Examples

The wording turns on what the reader is to the activity, as a role: the one it was done to (`:object`), the one who did it (`:subject`), or neither (`:other`):

    iex> phrase_for(:follow, :object)
    "followed you"

    iex> phrase_for(:follow, :subject)
    "You are now following"

    iex> phrase_for(:follow, :other)
    "followed"

# `published_to?`

Whether this activity was published to one of the user's notifications-class feeds (notifications or inbox).

Mastodon models a direct message as a `mention` notification, so the inbox counts here as well as the notifications feed: reading only the latter made a fetch by id answer "not found" for a DM the list had already shown.

# `query_filters_for`

What a category selects in a feed query, for the person reading: its `filters:` with its `parameterized:` resolved for them (`tags: [:me]` becomes the reader), or its activity types when it declares no filters.

The query side of what a category is, and the only one: chips apply it directly, and the centre's switches and the Mastodon API's type filters reach it through the `notification_categories`/`exclude_notification_categories` feed filters. The in-memory side is `Bonfire.Social.Activities.experienced_as/2` with each category's `experiences:`, which is what push, email, a row's wording and the Mastodon type go by, since fan-out decides per recipient without a query each. The two cannot share code, so `Bonfire.Social.NotificationCategoriesEquivalenceTest` holds them together: change what a category selects here, or what `experienced_as/2` answers, and that test says whether the other needs the same change.

# `row_groups`

The headings the preferences page sorts its rows under, in display order, from config: `{key, %{name: ...}}`. A row category names its heading with `group:`.

# `show_in_centre?`

Whether this user wants a category in their notifications feed. On unless they said otherwise.

# `show_in_centre_key`

The settings key holding whether a category appears in this user's notifications feed.

# `shown?`

Whether a category appears on a surface (`:chip` or `:row`) for the current reader.

`:unimplemented` entries are declared so their shape is visible, and render only while the
instance shows unbuilt UI.

# `unseen_count`

How many of the user's notifications are unseen, counted per account as Seen is (bonfire-app#2220); 0 when the feed or the count can't be read. Pass `current_account:` (or `current_account_id:`) when the caller has it: otherwise it is resolved from the user, with one more query; `feed_id:` when the caller has the notifications feed id; `limit:` to count no further. Shared by the GraphQL `unseenNotificationsCount` and the notifications SSE stream (review 4, decision U1-a).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
