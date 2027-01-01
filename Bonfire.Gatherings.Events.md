# `Bonfire.Gatherings.Events`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/contexts/events.ex#L1)

Creating, reading and listing native events (`Bonfire.Gatherings.Event`).

# `accept_invite_link`

Invites someone who used an invite link to the event that `inviter` made (`Bonfire.Invite.Links.use_link/2`), as `Bonfire.Gatherings.RSVPs.invite/4` does by name, with the same checks. They then answer it themselves.

Returns `{:ok, %{invited: true}}`, with `already: true` for someone who was invited or has answered. Refused for an event hosted elsewhere, as only its host offers invitations.

# `ap_publish_activity`

Builds the activity that sends an event made here: its `Create`, or an `Update` for the verbs `:update` and `:edit`, with the event as an FEP-8a8e `Event`.

The recipients, content, media, interaction policy and addressing are those of a post (`Bonfire.Federate.ActivityPub.AdapterUtils.ap_build_outgoing_object/5`); the event adds `startTime` and `endTime`, `timezone`, `location` (a `Place` for its primary geolocation, and a `VirtualLocation` for its online address), `externalParticipationUrl` and how it takes answers (`with_attendance/1`).

# `ap_receive_activity`

# `base_changeset`

The event's own changeset (its mixins); the epic adds post content, thread, boundaries, activity and creator.

# `category_facets`

The ids of the categories (topics, groups, labels; not hashtags) that tag the events of a list (`:upcoming` for now), most used first, at most `limit`: the facets of that list, as a search shows only the filters found in its results.

Counted over every event of the list with no boundary check, and cached instance-wide (`cache: :reset` or `:refresh` to recompute), so a page filters them for its viewer (they may not see every category).

# `category_facets_my`

As `category_facets/2`, but counted and cached per user and feed (`:my_events` by default, or `feed_name: :following`).

One counting query per user and feed scope per expiry: the feed's query gives the ids of the events, which are grouped by category in the database.

# `create`

Creates an event by running the `:create` epic configured in `Bonfire.Gatherings.RuntimeConfig`.

Options: `current_user`, `event_attrs` (`post_content`, `time_span`, optionally `primary_geolocation`), `boundary`, and `membership` (who may attend, a slug of the membership dimension, applied in the transaction that stores the event, so a refused one leaves no event, and before it is sent, as what it says of taking answers is read from it; without one, the creator's default event preset applies, and `false` applies nothing).

# `ended?`

Whether the event has ended at `now`, by the rule `list_past/1` uses: its end has passed, or with no end the day it starts is over, in the event's time zone (UTC when it has none, or one that is not known).

Reads the event's loaded `time_span` and queries nothing, so preload it first: it raises on an association that is not loaded. An event with no time span has not ended. For a list of events from the database, filter with `list_past/1` or `list_upcoming/1` instead.

# `federation_module`

# `indexing_object_format`

The document `Bonfire.Search` indexes for an event, under its own type: its name, summary and body, its creator, and its place. Loads only what isn't loaded yet; given a bare pointer, loads the event first, as a pointer has no place mixin.

# `invite`

# `invite_link_preview`

What an invite link to the event says about it (`Bonfire.Invite.Links.invitation/2`): its name, and whether the person organises it, was invited or has answered. Checks no boundary, as whoever holds the link may read the event.

# `known_timezone`

The IANA zone if known, else nil.

# `list_by_feed`

Lists events through the feed loader (`Bonfire.Social.FeedLoader`), so the feed filters apply (`time_span`, `happening_from`, `happening_until`, `sort_by: :starts_at`, `nearby`, `tags`, `time_limit`, ...), a page at a time, as `%{edges: events, page_info: page_info}`: the events are the objects of the activities the feed returns.

`time` (`:upcoming` or `:past`) sets the defaults, which `filters` override: the side of now, and the order of the start dates (earliest first for upcoming, latest first for past). Options: those of the feed loader (`current_user`, `after`, ...), `feed_name` (`:explore` for Discover by default, `:following` for events posted or boosted by accounts the viewer follows, `:my_events` for events they organise or answered Going or Interested), and `ids` to keep to those events only (eg. a search's hits, `search/2`; none when the list is empty).

# `list_paginated`

Lists events the viewer may see, a page at a time.

# `list_past`

Lists the events the viewer may see that have ended (the opposite of `list_upcoming/1`: an end passed, or with no end the end of the day it starts passed), most recent start first, a page at a time.

# `list_upcoming`

Lists the events the viewer may see that have not ended yet (happening now included: an end still ahead, or with no end the end of the day it starts still ahead), earliest start first, a page at a time.

The time span is inner-joined (every event has one), so the order can use the index on `has_beginning`.

# `list_upcoming_by_circle`

Up to `limit` upcoming events created by the members of `circle` that the viewer (`current_user`) may `:see`, or with no circle every upcoming event whose poster they may `:see`, so someone undiscoverable is left out either way (as `Bonfire.Boundaries.Circles.list_members/2` leaves them out). `preload:` is what to load on them.

Returns `{:ok, circle, events}` (circle nil without one), or `{:error, :not_found}` when the circle can't be read, has no one to show, or there are no events: a circle the viewer can't read isn't told apart from one that doesn't exist.

# `offset_timezone`

The `Etc/GMT±N` zone of a time's whole-hour offset (its sign is inverted, as in IANA: `+02:00` is `Etc/GMT-2`), else nil: for `Z`, `+00:00`, `-00:00`, an offset with minutes, or no offset.

# `query`

# `query_module`

# `query_paginated`

The query behind `list_paginated/2`.

# `read`

Reads one event, checking that the viewer may read it.

# `remote_membership_slug`

The membership slug an event hosted elsewhere gets from what its host's document (the map of an AP `Event`) says of who may attend: `open`, `on_request` or `invite_only`, never nil.

`joinMode` first (Mobilizon's: `free`, `restricted`, `external`; an absent one is read as `free`), else FEP-1cbd's `canAttend`; a value we do not know grants nothing (`invite_only`). Not for an event hosted here: what its membership is was chosen here (`Bonfire.Boundaries.Presets.membership_slug/1`).

# `remote_organisers`

The ActivityPub ids of those who organise an event hosted elsewhere, from its stored AP document and what is already held here (nothing is fetched):

  * every actor in its `attributedTo`
  * for one of those that is a group, also the people held as its moderators
  * the actors held here that its FEP-8a8e `organizers` name by id. An entry with only a name and a page (as Lauti sends) is not one

Empty for an event with no stored document. Limitation: it can only know what was stored, so an `attributedTo` that was reduced to one actor when the event arrived names only that one. Not for an event hosted here, whose organiser is its creator.

# `schema_module`

# `search`

The ids of the events the search index finds for `term`, at most `search_limit` (config, default 100) from each index read, to pass as `ids:` to `list_upcoming/1`, which keeps its own filters, order, paging and the viewer's boundaries. Reads the public index, and the closed one too for a signed-in viewer. Returns nil when there is no search index (the page then offers no search), as `Bonfire.Classify.Categories.search_groups/2` does.

# `search_available?`

Whether there is a search index to ask (else `search/2` returns nil and the page offers no search).

# `start_days`

The days of `month` on which events start, in `time_zone` (UTC when it is not a known zone), as `Date`s in order: the dots of the events page's calendar (`Bonfire.Gatherings.Web.WidgetEventsCalendarLive`).

Counted through the feed loader as the list is (`list_by_feed/3`), with the list's own `filters` (its category or label `tags`, `nearby`, …), from the feed `feed_name` (`:explore`, `:following` or `:my_events`), within the viewer's boundaries (`current_user`), so the day of an event they may not see gets no dot. Ended events count too. The list's side of now, dates and order are left out: the month replaces them.

Not cached: a cached month kept the dots of events created, edited, deleted or hidden since, and deletes and boundary changes happen outside this module, so no cache key could be cleared on every write. It is one query per month shown, on the indexed `has_beginning`.

# `tag_groups`

The `tags` filter of a list of events by a category and/or a tag (a label), as the events page and its calendar feed (`Bonfire.Gatherings.CalendarFeed`) both use it: `{:ok, %{category: category, tag: tag, tags: groups}}`, where `groups` is a list of lists of ids (an event must be tagged with one of each list: the category and its direct subtopics, and the tag alone), or `[]` when there is neither.

`category_ref` and `tag_ref` are a username or an id, or `nil`. Each is found with the viewer's read boundary (`current_user` in `opts`), so one they may not read is `{:error, :not_found}` like one that does not exist. Limitations: one level of subtopics (as a group's page lists), the tag has none; needs `bonfire_classify`, else `{:error, :not_found}`.

Cost: one query for each of `category_ref` and `tag_ref` given, one more for the category's subtopics.

# `update`

Updates an event's name, summary and body, its time span, its place, and its hashtags and categories.

`attrs` as for `create/1`'s `event_attrs`, plus `hashtags` (a map, as `Bonfire.Tag.ap_receive_hashtags/1` gives) and `tags`.

Once saved, an `Update` is sent out for an event made here, unless `skip_federation` is given in `opts`: an update that arrived as an ActivityPub activity (from a remote server, or a C2S client, whose own activity goes out) is not built again.

# `with_attendance`

An event document (the map of an AP `Event`) with how it takes answers, where it says nothing of it, from who may attend it (a slug of the membership dimension, as `Bonfire.Boundaries.Presets.membership_slug/1` reads it off an event): `joinMode`, and who may attend as `interactionPolicy.canAttend`, beside what the policy already holds (eg. `canReply`).

- `open`: `free`, with the event's audience approved automatically.
- `on_request`: `restricted`, with the event's audience approved manually.
- `invite_only`: `invite`, with no one approved.
- `local:members`: `invite`, with only the event's author (`attributedTo`) approved: people of other instances are not let in, and there is no way to name only the people of this instance on the wire.

An event that sends people elsewhere to answer is `external`, and states no `canAttend`, whatever its slug.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
