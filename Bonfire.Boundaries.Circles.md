# `Bonfire.Boundaries.Circles`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/circles.ex#L1)

Functions to create, query, and manage circles, which are used to group users (for the purpose of control access to various resources).

Circles are a way of categorizing users. Each user can have their own set of circles to categorize other users. Circles allow a user to group work colleagues differently from friends for example, and to allow different interactions for users in each circle or limit content visibility on a per-item basis.

> Circles are a tool that can be used to establish relationships. They are representations of multifaceted relationships that you have with people in your life. Circles can help you understand the different levels of intimacy and trust that you have with different people, as well the different contexts or topics which are relevant to particular relationships, and can help build stronger, healthier relationships.

> In Bonfire, you can define circles based on your unique style of relationships and interests. For example, you might create a circle for your colleagues, which can help you keep track of work-related content and collaborate with them more efficiently. You could also have a locals circle, with which you may share and discover local events, news, and recommendations. You might also create a comrades circle, to stay connected with fellow activists and organise around shared goals. Finally, you could create a happy hour circle, to coordinate social gatherings with local friends or colleagues, and the crew for your inner circle. With circles, you have the flexibility to manage your relationships and social activities in a way that makes sense for you.

The corresponding Ecto schema are `Bonfire.Data.AccessControl.Circle` and `Bonfire.Data.AccessControl.Encircle` which is defined in a [seperate repo](https://github.com/bonfire-networks/bonfire_data_access_control).

# `add_to_circles`

Adds subject(s) to circle(s).

## Examples

    iex> Bonfire.Boundaries.Circles.add_to_circles(user, circle)
    {:ok, %Encircle{}}

    iex> Bonfire.Boundaries.Circles.add_to_circles([user1, user2], [circle1, circle2])
    [{{:ok, %Encircle{}}, {:ok, %Encircle{}}}, {{:ok, %Encircle{}}, {:ok, %Encircle{}}}]

# `built_in_ids`

Returns a list of built-in circle IDs.

# `caretakers_with_stereotype`

Which of `caretaker_ids` have a circle of this stereotype (eg. `:group_members`), in one query, without creating any (unlike `get_or_create_stereotype_circle/2`).

## Examples

    iex> Bonfire.Boundaries.Circles.caretakers_with_stereotype([group_id, topic_id], :group_members)
    [group_id]

# `changeset`

# `changeset`

# `circle_ids`

Converts a list of circles to circle IDs.

## Examples

    iex> Bonfire.Boundaries.Circles.circle_ids([:guest, :local])
    ["guest_circle_id", "local_circle_id"]

    iex> Bonfire.Boundaries.Circles.circle_ids(%{id: "user_id"})
    "user_id"

# `circle_name`

Returns the localised name of a circle, preferring its own name and falling back to the name of the built-in stereotype it is based on ("Anyone on the internet", "Local users", ...).

Use this rather than localising a stereotype name at the call site. Those names are declared here (in `Bonfire.Boundaries.RuntimeConfig`), so they are extracted into the `bonfire_boundaries` gettext domain — and a gettext lookup only ever searches one domain, so localising from a `bonfire_ui_boundaries` component asks the wrong one and silently yields untranslated English. Only the stereotype name goes through gettext: a user's own circle name is their text, not a translatable string.

# `circles`

Returns a list of special built-in circles (e.g., guest, local, activity_pub).

# `circles_containing_subject`

Returns circles owned by `owner` that contain `subject` as a member.

Excludes stereotypes and built-in circles (only returns user-created circles).

## Examples

    iex> Bonfire.Boundaries.Circles.circles_containing_subject(owner, subject_id)
    [%Circle{id: "circle_id", named: %{name: "Friends"}}, ...]

# `count_members`

Counts the total number of members in a circle.

# `count_members_in_all_circles`

Counts the total number of subjects present in ALL of the given circles (intersection count).
Used to get the total blocked count for the blocked tab where a subject must be in both ghost_them and silence_them circles.

# `count_members_of_objects`

Counts the members of the same named stereotype circle across several owner objects.

Returns `%{object_id => count}`, including zero for empty circles and omitting owners without a matching circle.

# `create`

Creates a new circle for the provided user.

## Examples

    iex> Bonfire.Boundaries.Circles.create(caretaker, %{named: %{name: "My Circle"}})
    {:ok, %Circle{id: "new_circle_id", name: "My Circle"}}

# `create_stereotype_circle`

# `delete`

Deletes a circle and its associated data, including membership and boundary information. This will affect all objects previously shared with members of this circle

## Examples

    iex> Bonfire.Boundaries.Circles.delete(circle, [current_user: user])

    iex> Bonfire.Boundaries.Circles.delete("circle_id", [current_user: user])

# `details_changeset`

Builds the validation changeset for editable circle details.

## Examples

    iex> Bonfire.Boundaries.Circles.details_changeset(%{name: "Friends"}).valid?
    true

    iex> Bonfire.Boundaries.Circles.details_changeset(%{name: ""}).valid?
    false

# `edit`

Edits a circle's attributes.

## Examples

    iex> Bonfire.Boundaries.Circles.edit(circle, user, %{name: "Updated Circle"})
    {:ok, %Circle{id: "circle_id", name: "Updated Circle"}}

# `empty_circles`

Empties circles by removing all members.

## Examples

    iex> Bonfire.Boundaries.Circles.empty_circles([circle1, circle2])
    {10, nil}

# `encircle_requires`

What a built-in circle's config says about changing its members with a plain add or remove: `{verb, :instance}` (that verb on the instance), `{verb, :circle}` (that verb on the circle, through its own ACLs), or `false` for nobody, which is also the answer for a built-in that doesn't say and for any other circle.

# `encircled_by_objects_stereoptypes?`

Batch-checks which of the given objects (e.g. groups) the subject is a member of,
via a named stereotype circle owned by each object.

Returns a map of `%{object_id => true}` for each object whose stereotype circle
contains the subject. Single query.

## Examples

    iex> encircled_by_objects_stereoptypes?(user, group_ids, :group_members)
    %{"group1_id" => true, "group3_id" => true}

# `encircled_subset`

Batch version of `is_encircled_by?/2`: given many `subjects` and many `circles`, returns a `MapSet`
of the subject IDs that are encircled by **any** of the circles, in a single query. Use to
pre-resolve membership for a whole set (e.g. allowlist checks) and avoid per-subject n+1.

# `exists?`

# `get`

Gets a circle by ID, after checking boundaries to see if this is a list shared with me

# `get_built_in`

Retrieves a circle by its slug or ID.

## Examples

    iex> Bonfire.Boundaries.Circles.get_built_in(:guest)
    %{id: "guest_circle_id", name: "Guest"}

    iex> Bonfire.Boundaries.Circles.get_built_in("circle_id")
    %{id: "circle_id", name: "Custom Circle"}

# `get_built_in!`

# `get_by_name`

Retrieves a circle by name for a caretaker.

## Examples

    iex> Bonfire.Boundaries.Circles.get_by_name("My Circle", user)
    {:ok, %Circle{id: "circle_id", name: "My Circle"}}

# `get_for_caretaker`

Retrieves a circle for a caretaker by ID.

## Examples

    iex> Bonfire.Boundaries.Circles.get_for_caretaker("circle_id", user)
    {:ok, %Circle{id: "circle_id", name: "My Circle"}}

# `get_for_instance`

# `get_for_manager`

Gets a circle that the current user owns or is permitted to configure. Refuses built-in and stereotype circles (e.g. follower/followed bookkeeping), which must not be edited or deleted from management UIs.

# `get_id`

Retrieves the ID of a circle by its slug.

## Examples

    iex> Bonfire.Boundaries.Circles.get_id(:guest)
    "guest_circle_id"

    iex> Bonfire.Boundaries.Circles.get_id(:nonexistent)
    nil

# `get_id!`

# `get_or_create`

Retrieves or creates a circle by name for a caretaker.

## Examples

    iex> Bonfire.Boundaries.Circles.get_or_create("New Circle", user)
    {:ok, %Circle{id: "new_circle_id", name: "New Circle"}}

# `get_or_create_stereotype_circle`

# `get_slug`

Retrieves a circle slug by its ID or name.

  ## Examples

    iex> get_slug("guest_circle_id")
    :guest

# `get_slugs`

# `get_stereotype_circle_ids`

Fast lookup of user's stereotype circle IDs (for block checking).

Unlike `get_stereotype_circles/2`, this function returns only circle IDs without loading full circle structs or associations. Use this when you only need IDs for membership checks.

## Examples

    iex> Bonfire.Boundaries.Circles.get_stereotype_circle_ids(user, [:ghost_them, :silence_them])
    ["circle_id_1", "circle_id_2"]

# `get_stereotype_circles`

Retrieves stereotype circles for a subject.

## Examples

    iex> Bonfire.Boundaries.Circles.get_stereotype_circles(user, [:follow, :block])
    [%Circle{id: "follow_circle_id", name: "Follow"}, %Circle{id: "block_circle_id", name: "Block"}]

# `get_tuple`

Retrieves a tuple containing the name and ID of a circle by its slug or ID.

## Examples

    iex> Bonfire.Boundaries.Circles.get_tuple(:guest)
    {"Guest", "guest_circle_id"}

    iex> Bonfire.Boundaries.Circles.get_tuple("circle_id")
    {:my_circle, %{id: "circle_id", name: "My Circle"}}

# `ids_for_stereotypes`

Returns IDs of built-in circles matching the given stereotype slugs (e.g. `[:allow_them, :ghost_them]`).
Used to look up instance-wide singleton circles by stereotype.

# `is_built_in?`

Checks if a circle is a built-in circle.

# `is_encircled_by?`

Checks if a subject is encircled by a circle or list of circles.

## Examples

    iex> Bonfire.Boundaries.Circles.is_encircled_by?(user, circle)
    true

    iex> Bonfire.Boundaries.Circles.is_encircled_by?(user, [circle1, circle2])
    false

# `is_stereotype?`

Checks if a circle is a stereotype circle.

## Examples

    iex> Bonfire.Boundaries.Circles.is_stereotype?("7DAPE0P1E1PERM1TT0F0110WME")
    true

    iex> Bonfire.Boundaries.Circles.is_stereotype?("custom_circle_id")
    false

# `leave_all_circles`

Removes user(s) from all circles.

## Examples

    iex> Bonfire.Boundaries.Circles.empty_circles([circle1, circle2])
    {10, nil}

# `list_built_ins`

Lists all built-in circles. Returns Circle structs.

## Examples

    iex> Bonfire.Boundaries.Circles.list_built_ins()
    [%Circle{id: "guest_circle_id", name: "Guest"}, %Circle{id: "local_circle_id", name: "Local"}]

# `list_by_ids`

Lists circles by their IDs.

## Examples

    iex> Bonfire.Boundaries.Circles.list_by_ids(["circle_id1", "circle_id2"])
    [%Circle{id: "circle_id1", name: "Circle 1"}, %Circle{id: "circle_id2", name: "Circle 2"}]

# `list_by_names`

Batch version of `get_by_name/2`: load circles for a list of names owned by the caretaker (reuses the same `query_basic_my`).

# `list_member_previews`

Lists a small, preloaded member preview for each requested circle in one query.

The result is keyed by circle ID and each value contains at most `:limit` encircle records.

## Examples

    iex> Bonfire.Boundaries.Circles.list_member_previews([], limit: 3)
    %{}

# `list_member_users`

The members of a circle as users, in one query, with their character (and its `peered`) loaded, which is what a notification feed is looked up from. Not paginated. `list_members/2` returns the `Encircle` rows instead, with the subject not loaded.

## Examples

    iex> Bonfire.Boundaries.Circles.list_member_users(circle)
    [%Bonfire.Data.Identity.User{}, ...]

# `list_members`

Lists members of a circle with cursor-based pagination using Paginator. Pass `:search` to match a substring of their name or username, case-insensitively, before pagination.

## Options
  * `:cursor` - The cursor for pagination (optional)
  * `:limit` - The maximum number of members to return (default: 12)
  * `:preload` - Associations to preload (optional)

## Examples
    iex> list_members("circle_id", limit: 10)
    %Paginator.Page{entries: [%Encircle{}, ...], metadata: %{...}}

# `list_members_in_all_circles`

Lists members that appear in ALL of the given circles (intersection).
Supports cursor-based pagination.

This is used for the "blocked" tab which requires users to be in both
the ghost_them AND silence_them circles.

## Examples

    iex> list_members_in_all_circles(["circle_id_1", "circle_id_2"])
    %{edges: [%Encircle{}, ...], page_info: %{...}}

# `list_my`

Lists circles owned by a user.

Includes circles we are the registered caretakers of that we are
permitted to see. If any circles are created without permitting the
user to see them, they will not be shown.

## Examples

    iex> Bonfire.Boundaries.Circles.list_my(user)
    [%Circle{id: "circle_id1", name: "My Circle 1"}, %Circle{id: "circle_id2", name: "My Circle 2"}]

# `list_my_defaults`

Lists default circles for a user.

## Examples

    iex> Bonfire.Boundaries.Circles.list_my_defaults()
    [{"Guest", "guest_circle_id"}, {"Local", "local_circle_id"}, {"ActivityPub", "activity_pub_circle_id"}]

# `list_my_for_manager`

Lists a user's editable circles with member counts for management interfaces.

Results exclude built-in and stereotype circles when requested and are returned newest first.

## Examples

    iex> Bonfire.Boundaries.Circles.list_my_for_manager(user, exclude_built_ins: true)
    [%Circle{encircles_count: 2}]

# `list_my_for_sidebar`

Fast query for sidebar - uses indexed lookup on caretaker_id first.
Only preloads :named and :stereotyped (what sidebar actually uses).

## Examples

    iex> Bonfire.Boundaries.Circles.list_my_for_sidebar(user, exclude_stereotypes: true)
    [%Circle{id: "circle_id1", named: %{name: "My Circle"}}]

# `list_my_with_counts`

Lists circles owned by a user with member counts.

## Examples

    iex> Bonfire.Boundaries.Circles.list_my_with_counts(user)
    [%Circle{id: "circle_id1", name: "My Circle", encircles_count: 5}]

# `list_my_with_global`

Lists circles owned by a user and global/built-in circles.

## Examples

    iex> Bonfire.Boundaries.Circles.list_my_with_global(user)
    [%Circle{id: "circle_id1", name: "My Circle"}, %Circle{id: "global_circle_id", name: "Global Circle"}]

# `list_subject_in_circles`

Determines if a user is in specific circles.
Returns the original circles list with a boolean field added to each circle.

# `list_suggested_profiles`

Lists the curated "suggested profiles" — the members (subjects) of the instance's
suggested-profiles circle, which admins/mods manage at `settings/instance/suggested_profiles`.

The result is cached for 6h, and is the single shared loader used by both the "Who to follow"
widget and the Masto `/api/v2/suggestions` API. Subjects come with `:profile`, `:named` and
`character: [:peered]` preloaded (for locality).

Pass the standard `:cache` opt to control caching: `cache: false` bypasses it, `cache: :refresh`
busts + recomputes (what the widget's manual "refresh" button calls), `cache: :reset` only clears.

# `list_user_built_ins`

Returns a list of built-in and stereotyped circle structs for the user.

## Options

  * `:include_circles` - restrict which built-in circles to include (list of atoms, defaults to all)

## Examples

    iex> list_user_built_ins(user)
    [%Circle{id: "0AND0MSTRANGERS0FF1NTERNET", name: l("Guests")}, ...]

    iex> list_user_built_ins(user, include_circles: [:followers, :public])
    [%Circle{id: "0AND0MSTRANGERS0FF1NTERNET", name: l("Guests")}, %Circle{id: "XYZ", name: l("Followers")}, ...]

# `list_visible`

Lists visible circles for a user.

## Examples

    iex> Bonfire.Boundaries.Circles.list_visible(user)
    [%Circle{id: "circle_id1", name: "Circle 1"}, %Circle{id: "circle_id2", name: "Circle 2"}]

# `may_encircle_built_ins?`

Whether `user` may change the members of the built-in `circles` with a plain add or remove, as each one's `encircle_requires/1` says. Answers for all of them at once: one that doesn't allow it refuses the lot. A change of members is an admin action, so an acting user whose admin flag isn't loaded is an error in tests rather than a silent refusal (see `Bonfire.Boundaries.can?/4`'s `ensure_admin_check`).

# `member_exists?`

Whether a circle has a `:remote` or `:local` member (see `member_ids/3`), as one `exists?` query.

# `member_ids`

The ids of a circle's members who are `:remote` (their character has a `Peered` row) or `:local`, except those given in `:except` (eg. a group, which is a member of its own circle and is peered when mirrored).

One query, with no member loaded.

# `names_encircled_by_query`

A query of the names of the circles owned by `caretaker` that any of the circles `holder_circles` (ids or circles) holds as a member. Meant to be used as a subquery, eg. `where: name in subquery(query)` or `not in`, to compare names in the database instead of sending them as parameters. Circles with no name are left out.

# `purge_members_embeds`

Removes the saved copies of the embeds that depend on who a circle shows (its members, and their events), every circle's, as each widget's copies share one tag. Called when membership, someone's discoverability or a circle's boundary changes, so the list of those widgets lives here only.

# `query`

Generates a query for circles 

## Examples

    iex> Bonfire.Boundaries.Circles.query(exclude_built_ins: true)

# `query_as_circle`

The built-in circle a viewer counts as, for content loaded once and shared by everyone in that circle (eg. a widget's cache), and the opts to load it as that circle: `{:guest, []}` with no viewer, `{:local, [current_user_id: <the local users circle's id>]}` for a signed-in one. Key the cache on the circle, and check what each viewer may see when rendering (eg. `Bonfire.UI.Boundaries.IfCan`), since a viewer may have blocked someone in it.

## Examples

    iex> Bonfire.Boundaries.Circles.query_as_circle(nil)
    {:guest, []}

# `query_my`

Generates a query for circles owned by a user.

## Examples

    iex> Bonfire.Boundaries.Circles.query_my(user)

# `query_my_by_id`

Generates a query for a specific circle owned by a user.

## Examples

    iex> Bonfire.Boundaries.Circles.query_my_by_id("circle_id", user)

# `query_object_ids_for_member`

Returns a subquery of owner IDs whose named stereotype circle contains the subject; callers must check access to the owners.

# `query_visible`

Generates a query for visible circles for a user.

## Examples

    iex> Bonfire.Boundaries.Circles.query_visible(user)
    #Ecto.Query<...>

# `readable_ids`

The circle ids, of those given, that `user` may read (as `get/2` opens a circle, with `:read`); a guest (`nil`) reads only circles shared with guests, and anything that is not an id is dropped. For filters that narrow a feed to a circle's members: anyone else's list or block circle would show who is in it.

# `remove_from_circles`

Removes a user from circles.

## Examples

    iex> Bonfire.Boundaries.Circles.remove_from_circles(user, circle)
    {1, nil}

    iex> Bonfire.Boundaries.Circles.remove_from_circles(user, [circle1, circle2])
    {2, nil}

# `resolve_id`

The id of a circle given by name, where a stereotype (eg. `:followers`) means `owner`'s own circle of that kind, since nobody is a member of the stereotype itself. `nil` when the owner has none.

# `stereotype_circle_ids_by_caretaker`

The circles of these stereotypes (eg. `:group_members`) that each of `caretaker_ids` has, as `{caretaker_id, stereotype_id, circle_id}`, in one query, without creating any (as `caretakers_with_stereotype/2`). For `list_member_previews/2`, which is keyed by circle.

# `stereotype_circle_ids_for`

Returns IDs of stereotype circles for a user, with nil-safe handling.

# `stereotype_circles_for`

Returns full Circle structs for the given user's stereotype circles, with nil/Circle guard handling.
When given a `%Circle{}` directly (e.g. already-resolved instance circle), returns it as-is.

# `stereotype_ids`

Returns a list of stereotype circle IDs.

# `stereotype_ids`

# `stereotype_name`

Returns the localised name of the built-in stereotype a circle is based on, or nil.

See `circle_name/1` for why localising this at the call site does not work.

# `stereotypes`

Returns a list of stereotype IDs for a specific category.

## Examples

    iex> Bonfire.Boundaries.Circles.stereotypes(:follow)

    iex> Bonfire.Boundaries.Circles.stereotypes(:block)

# `subject_ids_in_circles`

Returns the IDs of subjects that are members of any of the given circles.

## Examples

    iex> Bonfire.Boundaries.Circles.subject_ids_in_circles([user1, user2], [circle1, circle2])
    ["user1_id"]

This is useful for efficiently filtering blocked users in batch.

# `to_circle_ids`

Converts a list of circles to circle IDs, including adding default circles (such as local or activity_pub when relevant)

## Examples

    iex> Bonfire.Boundaries.Circles.to_circle_ids([:guest, :custom])
    ["guest_circle_id", "custom_circle_id", "local_circle_id", "activity_pub_circle_id"]

# `visible_member_ids`

The ids of all of a circle's members that `current_user` may `:see` (a guest without one), as `list_members/2` checks them, in one query, not paginated. For filtering by who is in a circle (eg. the events of its members) without leaving out anyone past a page.

## Examples

    iex> Bonfire.Boundaries.Circles.visible_member_ids(circle, current_user: nil)
    ["01J...", ...]

---

*Consult [api-reference.md](api-reference.md) for complete listing*
