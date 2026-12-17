# `Bonfire.Social.Activities`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/activities.ex#L1)

Helpers to create or query (though that's usually done through `Bonfire.Social.FeedActivities`) activities, preload relevant associations, and otherwise massage activity-related data.

This is the [context](https://hexdocs.pm/phoenix/contexts.html) for `Bonfire.Data.Social.Activity`, which has these fields:
- id: primary key (which when the verb is Create usually matches the related Object)
- subject: references the who (eg. a user)
- verb: what kind of action (eg. references Like or Follow in `Bonfire.Data.AccessControl.Verb`)
- object: references the what (eg. a specific post)

# `activity_preloads`

Applies preloads to a query or or post-loads to object(s) with the specified options. See `activity_preloads/3` for what preload options you can specify.

## Examples

    > activity_preloads(query, preload: [])
    # Query with applied activity preloads

# `activity_preloads`

Applies preloads to a query or or post-loads to object(s) with the specified preloads and options.

## Examples

    > activity_preloads(query, [], [])
    # Original query, with no extra joins/preloads

    > activity_preloads(object, [], [])
    # Original object, with no extra assocs preloads

    > activity_preloads(object_or_query, [:with_creator], [])
    # Object or query with extra assocs preloads

    > activity_preloads(object_or_query, [:feed, :with_reply_to, :with_media, :with_object_more, :maybe_with_labelled])
    # Object or query several extra assoc preloads

# `activity_under_media`

Processes and structures activity data within a media.

## Examples

    iex> %{id: 1, activity: %{id: 2}} = activity_under_media(%{activity: %Bonfire.Data.Social.Activity{id: 2, media: %{id: 1}}})

# `activity_under_media`

# `activity_under_object`

Processes and structures activity data within an object.

## Examples

    iex> %{id: 1, activity: %{id: 2}} = activity_under_object(%{id: 1, activity: %Bonfire.Data.Social.Activity{id: 2}})

# `activity_under_object`

# `all_verb_names`

Outputs the names of all object verbs for localization, for the purpose of adding to the localisation strings, as long as the output is piped through to localise_strings/1 at compile time.

# `all_verb_names_conjugated`

Returns every past-tense string `verb_display/1` can render: the conjugated verb on its own ("Boosted"), and the "requested to …" phrase built when a verb governs another ("Requested to follow").

`Bonfire.Social.Localise` hands these to gettext extraction under the `"verb: past tense"` context. They have to be enumerated because there is no literal `l("Boosted")` call anywhere for `mix gettext.extract` to walk, the strings are assembled at runtime.

The phrases are listed whole rather than interpolated (`"%{verb} to %{other}"`) on purpose: the second verb's required form is governed by the first, so a placeholder would give the translator something they cannot inflect. French wants "a demandé à suivre" — `à` plus a lowercase infinitive — and case-marking languages need more still. Interpolate data; enumerate phrases.

Base forms ("Boost") are not included: `bonfire_boundaries` declares those, and emitting them here would duplicate them into a second gettext domain. Nor are the "Boosted by" forms, which are literal `l/4` calls in the UI components that render them.

The names `experience_display_names/0` gives the kinds no verb declares are included too, or "wrote" and "sent" would read as English in every locale, in exactly the silent way this module's docs warn about. Built with `verb_past_tense/1`, the same function a render goes through, so what is extracted is what will be asked for.

# `all_verb_names_request_phrases`

Returns the un-conjugated "request to …" phrases — "Request to follow", "Request to create".

Kept separate from `all_verb_names_conjugated/0` because these are the base form, not past tense, so they take no context (like the capability names `bonfire_boundaries` declares) rather than `"verb: past tense"`. Emitting both lists under one context would mislabel half of them, and `localise_strings/3` applies a single context per list.

Listed whole rather than interpolated for the same reason as the past-tense phrases: the governed verb's form depends on the verb governing it, so a placeholder gives the translator nothing they can inflect.

# `as_permitted_for`

Filters a query to include only permitted objects.

## Examples

    > as_permitted_for(query, [])
    # Filtered query

# `build_assoc`

# `build_assoc`

# `by_subject_verb_object_q`

# `cast`

Casts a changeset with the provided verb, creator and options.

## Examples

    > cast(changeset, :like, %User{}, feed_ids: [])
    # Changeset with associations set

# `count_total`

Counts the total number of activities.

# `create`

Create an Activity.
NOTE: you will usually want to use `cast/3` instead or maybe `Objects.publish/5`

## Examples

    > create(%User{id: "1"}, :like, %Post{id: "1"})
    {:ok, %Activity{}}

# `creator`

# `creator_id`

# `delete`

Deletes activities by ID or struct, or using specific filters, if the current user (provided in opts) may delete them: they are the activity's subject, or may delete its object, or may delete anything on the instance. Pass `skip_boundary_check: true` for system paths that have checked already.

## Examples

    > delete(activity, current_user: me)
    # Number of deleted activities

    > delete("1", current_user: me)
    # Number of deleted activities

    > delete([id: "1"], skip_boundary_check: true)
    # Number of deleted activities

# `delete_by_object`

Deletes an activity by object ID.

## Examples

    > delete_by_object("1", current_user: me)
    # Number of deleted objects

# `delete_by_subject_verb_object`

Deletes an activity by subject, verb, and object.

Answers `{:ok, count}` so its callers can pass that on rather than each wrapping it themselves.

## Examples

    > delete_by_subject_verb_object(%User{id: "1"}, :like, %Post{id: "1"})
    {:ok, 1}

# `describe`

Describes an activity for somewhere it appears out of context, away from the feed row that would otherwise explain it.

Used by both things that tell someone about an activity when they are not looking at it: the in-app flash (`Bonfire.Social.LivePush`) and a notification's content (`Bonfire.Notify.Content`). It lives here because every choice in it is about this data model, which is also why both of those asking for it beats each keeping its own copy to drift.

Returns `%{title:, body:, url:, icon:}`: who did what, what it said, where tapping it lands, and a picture of whoever did it (their avatar, or the instance's icon when they have none).

Two things it deliberately leaves to the caller. It does not shorten the body, since how much room there is differs (a push payload has a size limit, a flash does not). And it does not decide whether the body may be shown at all: a direct message says who wrote rather than what they wrote, which belongs with the per-verb delivery data.

# `describe_parts`

The same description before any of it is put into words: `%{subject_name:, verb:, body:, url:, icon:}`.

Everything here comes from the data and none of it from a language, so it can be sent somewhere else to be worded there. Which is what the live path does: it holds the activity, so it resolves the verb (`verb_maybe_modify/2` needs the activity to know that a "Create" is really a reply), and broadcasts these fields, while each person's own process turns the verb into words in their own language. Rendering it once in the publisher's language would tell everybody what the publisher reads.

# `experience_display`

The word a row prints for what an activity was: "wrote", "boosted", "requested to follow".

Names the experience and conjugates the name into the reader's language, which is two steps a template should not have to know about. Call it where the word is printed rather than passing a word down the tree: a component that knows more can then say something else entirely, as a notification row does when it replaces the word with "mentioned you", and a locale cannot leave half the tree in English.

## Examples

    iex> experience_display(:boost)
    "boosted"

    iex> experience_display(:write)
    "wrote"

# `experience_display_name`

The name to display for what `experienced_as/2` decided this is, before it is conjugated by `verb_display/1`.

Keyed on the atom rather than on a display string, so the wording is looked up from what the activity *is* instead of being pattern-matched back out of what some other locale already called it. Most kinds take the name the verb registry declares; the rest are named by `experience_display_names/0`.

Two refinements stay in code, because they turn on the shape of the object rather than on wording: a `:reply` to something that is not a post reads as answering rather than replying, and a create that carries an economic action takes that action's own label.

## Examples

A registry verb carries its own name:

    iex> experience_display_name(:like)
    "Like"

Kinds no verb declares are named in config, which is also where a translator sees them:

    iex> experience_display_name(:respond)
    "Respond"

    iex> experience_display_name(:write)
    "Write"

    iex> experience_display_name(:quote_request)
    "Request to quote"

An ask of a kind nothing names is named after what was asked for:

    iex> experience_display_name(:request, %{edge: %{table_id: Bonfire.Common.Types.table_id(Bonfire.Data.Social.Boost)}})
    "Request to boost"

An economic event is named by the action it records:

    iex> experience_display_name(:create, %{object: %{action: %{label: "consume"}}})
    "consume"

# `experience_display_names`

What to call each kind `experienced_as/2` can return, where the name the verb registry declares is not what a reader should see.

Declared in `Bonfire.Social.RuntimeConfig`, which is also where the reason for it being config rather than a map here is written. Holds only the differences: kinds no verb covers, and kinds whose verb names the mechanism rather than the experience. Everything absent falls through to the verb's own declared name, so this never becomes a second copy of the registry.

# `experienced_as`

What kind of thing an activity was for the person being told about it: `:reply`, `:respond`, `:write`, `:mention`, `:message`, `:follow_request`, `:join_request`, `:quote_request`, or whatever verb it was stored as.

Not called a verb, because half of these are not one: no verb is declared for writing a post, for answering something that is not a post, or for asking to quote, since those are shapes an activity takes rather than permissions anyone grants. `experience_display_names/0` is what names the ones the verb registry cannot.

Two things the stored verb cannot say on its own, which is why this takes a recipient. A `:create` is the same row whether it reached somebody because they wrote what it replies to, because it names them, or because it went to a circle they are in, and those are three different notifications. And a `:request` is stored once for asking anything, with what was asked for on the edge.

One place answers it, because everything downstream has to agree: the notifications feed, what a push says, which preference decides whether to send it, and which Mastodon type a client is given. Callers that only have the activity (a feed row rendering for whoever is reading) pass that reader as the recipient.

This is the in-memory half of what a notification category is. The query half is `Bonfire.Social.Notifications.query_filters_for/2`, which chips, the centre's switches and both APIs select by. The two cannot share code, since one judges a loaded activity and the other writes SQL, so `Bonfire.Social.NotificationCategoriesEquivalenceTest` holds them together: a change here that moves a kind of activity from one category to another needs the matching change to that category's `filters:` in config, and that test says so.

A quote somebody made of your post is not here yet: an accepted quote is a `:request` edge with an `accepted_at`, not an activity of its own, so it arrives as `:quote_request` until that gets a row to point at.

## Examples

A verb that says what it is needs no recipient:

    iex> experienced_as(%{verb: %{verb: "Like"}})
    :like

Asking is one verb for every kind of ask, and a quote ask is the one whose edge a feed loads:

    iex> experienced_as(%{verb: %{verb: "Request"}, edge: %{table_id: Bonfire.Social.Quotes.quote_verb_id()}})
    :quote_request

An ask to join a group is the one whose edge carries the join verb:

    iex> experienced_as(%{verb: %{verb: "Request"}, edge: %{table_id: Bonfire.Boundaries.Verbs.get_id!(:join)}})
    :join_request

Anything else asked for is taken to be an ask to follow, which is the only other kind there is:

    iex> experienced_as(%{verb: %{verb: "Request"}})
    :follow_request

A create that names the reader is a mention of them, and the same row is nothing in particular to anybody else:

    iex> experienced_as(%{verb: %{verb: "Create"}, tags: [%{id: "01ARZ3NDEKTSV4RRFFQ69G5FAV"}]}, "01ARZ3NDEKTSV4RRFFQ69G5FAV")
    :mention

    iex> experienced_as(%{verb: %{verb: "Create"}, tags: [%{id: "01ARZ3NDEKTSV4RRFFQ69G5FAV"}]}, "01BX5ZZKBKACTAV9WEVGEMMVRZ")
    :create

A follow or a join is the same kind to everyone, including the one who made it (their request, granted); the wording tells them apart (`Bonfire.Social.Notifications.phrase_for/4`):

    iex> experienced_as(%{verb: %{verb: "Follow"}, subject_id: "01ARZ3NDEKTSV4RRFFQ69G5FAV"}, "01ARZ3NDEKTSV4RRFFQ69G5FAV")
    :follow

    iex> experienced_as(%{verb: %{verb: "Join"}, subject_id: "01ARZ3NDEKTSV4RRFFQ69G5FAV"}, "01BX5ZZKBKACTAV9WEVGEMMVRZ")
    :join

An emoji on something is a reaction, whatever verb carried it:

    iex> experienced_as(%{verb: %{verb: "Like"}, emoji: %{media_type: "emoji"}})
    :react

# `families_verb_ids`

The ids of the verbs in these families of `config :bonfire, :verb_families`, the same families `Bonfire.UI.Social.ActivityLive` renders by. For example `[:create, :reply]` is the verbs whose subject wrote the object. A name in a family that isn't a stored verb (an experience such as `:write`) is skipped.

# `fetch_cursor_value_fun`

Retrieves the cursor value for pagination based on field or data structure.

## Examples

    > fetch_cursor_value_fun(%{nested_replies_count: 5}, :reply_count)
    # returns the cursor value based on the number of replies

# `find_creator`

# `find_creator`

# `find_creator`

# `find_creator`

# `find_subject`

# `find_subject`

# `find_subject`

# `get`

Gets an activity by its ID.

## Examples

    > get("activity_id", [])

# `join_per_ap_activity`

# `load_object`

Loads an object based on its ID or pointer.

## Examples

    > load_object("object_id")

# `localise_describe`

Puts `describe_parts/1` into words, in the language of whoever is running this.

Only the verb needs a language, so only it is replaced: everything else the parts carry passes through, which is also what keeps a new field from having to be listed here as well.

# `maybe_filter`

# `maybe_join_creator`

# `maybe_join_filter_activity`

# `maybe_preload_creator`

Optionally joins the creator.

Performs a query optimization: only includes the creator if different from the subject or current user.

If `skip_loading_user_ids` is empty, the creator is always included. Otherwise, it is included only if it is different from the users in `skip_loading_user_ids`.

## Examples

    > maybe_preload_creator(query, [], [])
    # returns query with creator preloaded if different from the subject

    > maybe_preload_creator(query, [1, 2, 3], [])
    # returns query with creator included only if creator.id not in [1, 2, 3]

# `maybe_preload_subject`

Optimizes the query to optionally include the subject data.

If `skip_loading_user_ids` is empty, the subject is always included. Otherwise, it is included only if it is different from the users in `skip_loading_user_ids`.

## Examples

    > maybe_preload_subject(query, [], [])
    # returns query with subject preloaded

    > maybe_preload_subject(query, [1, 2, 3], [])
    # returns query with subject included only if subject.id not in [1, 2, 3]

# `maybe_remove_for_deleters_feeds`

# `maybe_with_labelled`

# `object_from_activity`

Retrieves or constructs the object from an activity.

## Examples

    iex> object_from_activity(%{object: %{id: 1}})
    %{id: 1}

# `object_preload_activity`

Preloads the activity for an object and verb.

## Examples

    > object_preload_activity(%Post{}, :like)
    # Object with preloaded activity

# `object_preload_create_activity`

Preloads the creation activity for an object.

## Examples

    > object_preload_create_activity(%Post{})
    # Object with preloaded creation activity

# `object_under_activity`

# `order_cursor_fields`

Provides cursor fields for ordering based on sort criteria.

## Examples

    > order_cursor_fields(:like_count, :asc)
    # returns cursor fields for ordering by number of likes in ascending order

# `order_pagination_opts`

Provides pagination options for ordering.

## Examples

    > order_pagination_opts(:like_count, :desc)
    # returns pagination options for ordering by number of likes in descending order

# `origin_scope`

The one origin a keep-rule value stands for: `:local`, `:remote` or `:any`, or `nil` when it names none (so the filter is not applied).

The value is what `FeedFilters` casts it to, a list (`[:local]`), but one atom or a string works too. Both origins together are `:any`.

## Examples

    iex> origin_scope([:local])
    :local

    iex> origin_scope("remote")
    :remote

    iex> origin_scope([:local, :remote])
    :any

    iex> origin_scope([:foo])
    nil

# `popularity_weights`

# `prepare_subject_and_creator`

# `put_assoc`

# `query`

Constructs a query based on filters and optional user context.

## Examples

    > query(filters)

    iex> query([my: :feed], [current_user: nil])
    ** (Bonfire.Fail.Auth) You need to log in first.

# `query_module`

# `query_object_preload_activity`

Preloads activity for objects in a query using the specified verb and object ID field.

## Examples

    > query_object_preload_activity(query, :like, :post_id, [])
    # Query with preloaded activities

# `query_object_preload_create_activity`

Preloads creation activity for objects in a query.

## Examples

    > query_object_preload_create_activity(query, [])
    # Query with preloaded creation activities

# `query_only_counted`

Keeps only rows with a count above 0 for a like, boost or reply count sort, to call after `query_order/5` (which joins the count). A feed lists only posts with a count, since one nobody reacted to isn't trending; this also turns the count's left join into an inner one, so the count-sort index can give the order and Postgres stops at the page limit instead of sorting every post in the time window. Thread replies don't call it: a reply nobody reacted to still belongs in its thread.

# `query_order`

Orders query results based on a specified field and sort order.

## Examples

    > query_order(query, :reply_count, :asc)
    # returns the query ordered by number of replies in ascending order

# `read`

Retrieves an activity based on a query and options.

## Examples

    > read(query)
    # returns an activity based on the provided query

    > read(object_id)
    # returns an activity for the provided object ID (usually a create activity)

# `read_query`

Constructs a query for reading activities based on input.

## Examples

    > read_query(query, opts)

    > read_query(object_id, opts)

# `reply_to_as_permitted_for`

# `schema_module`

# `show_subject_instead_of_object?`

Whether an activity of this kind, shown to the person it is about, shows whoever acted rather than its object: being followed, or asked to be followed, the object is the reader themselves, so what tells them something is who did it.

The one place this is decided, for the feed's card of a character (`Bonfire.UI.Me.Preview.CharacterLive`) and for how a notification of it is described out of context (`describe_parts/1`).

    iex> show_subject_instead_of_object?(:follow)
    true

    iex> show_subject_instead_of_object?(:like)
    false

# `tags_preload`

An activity's tags as the `:tags` postload loads them: mentioned characters with their profile, and a hashtag's name in `:named` (the API's `mentions`/`hashtags`, the web's chips).

# `verb_congugate`

# `verb_display`

Returns a localized and formatted display name for a verb.

## Examples

    iex> verb_display("create")

# `verb_id`

Retrieves or constructs an ID for a verb based on its name or identifier.

## Examples

    iex> verb_id(:create)

# `verb_maybe_modify`

Optionally modifies the verb based on activity context.

## Examples

    iex> verb_maybe_modify("Create", %{object: %{post_content: %{id: 1}}})
    "Write"

# `verb_name`

Returns the name of a verb based on its slug or identifier.

## Examples

    iex> verb_name(:create)
    "Create"

# `verb_past_tense`

The English past-tense form of a verb or phrase, which is the msgid `verb_display/1` looks up.

`Bonfire.Social.Localise` builds what it hands to gettext extraction with this same function, so extraction and lookup cannot drift: conjugation, the `Verbs` workaround and the downcasing all happen in one place rather than being restated on each side and matching by luck.

Downcased because these read mid-sentence ("alice boosted this") and the names they come from are capitalised. Downcasing the *translation* instead would flatten locales that capitalise.

# `verb_slug`

The verb of an activity as its slug, whether or not the verb is preloaded.

The slug is what the verb registry and every per-verb setting are keyed by, while a preloaded verb carries its display name ("Create") and an unloaded one only an id, so reading either directly gives two different answers for the same activity.

## Examples

    iex> verb_slug(%{verb: %{verb: "Create"}})
    :create

# `where_origin`

Keeps the rows of a (sub)query whose `field` on the named binding `as` points at a character of the given origin: `:local` has no `Peered` row, `:remote` has one, `:any` keeps every row. It is the "has / has no `Peered`" part the keep rules share.

Limit: a row whose `field` is `nil` counts as local, as nothing proves it is remote. `as` has to be a named binding of the query it is applied to, as the `Peered` probe is a subquery correlated to it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
