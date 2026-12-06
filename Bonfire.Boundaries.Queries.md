# `Bonfire.Boundaries.Queries`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/queries.ex#L1)

Helpers for writing common boundary-related queries, particularly for applying access control to queries.

This module provides macros and functions to assist with boundary checks and permission queries.

# `add_perms`
*macro* 

A macro that calls the `add_perms(bool?, bool?)` DB function

## Examples

    iex> import Bonfire.Boundaries.Queries
    iex> query = from(p in Summary, select: add_perms(p.read, p.write))

# `agg_perms`
*macro* 

A macro that calls the `agg_perms(bool?)` aggregate DB function for combining permissions.

## Examples

    iex> import Bonfire.Boundaries.Queries
    iex> query = from(p in Summary, group_by: p.object_id, having: agg_perms(p.value))

# `always_true_subquery`

# `base_summary_query`

# `boundarise`
*macro* 

A macro to apply boundary checks to a query.

## Examples

    iex> import Bonfire.Boundaries.Queries
    iex> query_visible_posts = from(p in Post)
                              |> boundarise(p.id, current_user: user)

    iex> query_editable_posts = from(p in Post)
                              |> boundarise(p.id, verbs: [:edit], current_user: user)

# `boundarise_query`

Applies the boundary check to `query`, filtering by the parent binding `alia`'s `field`
(the object id column), using the strategy resolved by `boundarise_strategy/1`. This is
the shared runtime implementation behind both the `boundarise/3` macro and
`object_boundarised/2` (the macro only exists to capture the `alias.field` reference).

# `boundarise_strategy`

Which query strategy `boundarise/3` / `object_boundarised/2` should use:

- `:summary_subquery` (default) — correlated aggregate over the summary shape (Ecto replica)
- `:view` — same, over the `bonfire_boundaries_summary` SQL view
- `:direct_exists` — two correlated index probes: `EXISTS(true grant) AND NOT EXISTS(false grant)`

Resolution: an explicit `:boundarise_strategy` opt, then the
`[Bonfire.Boundaries, :boundarise_strategy]` config, then `:summary_subquery`.

# `deny_all`

Fails a boundary check closed: the query matches nothing.

# `granted_verbs_on`

The verbs the subject may do on each of these objects, as `{object_id, verb_id}` pairs: granted to them or a circle they are in, and denied to neither, judged per verb (`bool_and`). One query for any number of objects, straight from the grants as `permission_probe/5` reads them rather than through the summary view, which for a page of a feed was ~20× slower (483ms against 23ms, measured on prod 16 October).

`Bonfire.Boundaries.boundaries_on_objects/3` loads a feed page's boundaries with it. A subject of `nil` is a guest.

# `granted_verbs_on_per_acl`

The same pairs as `granted_verbs_on/2`, judged once per ACL rather than once per object and ACL: objects mostly share preset ACLs, so a feed page's 20 posts reach ~230 ACL attachments but few distinct ACLs, and the per-object query looked the same grants up again for each (229 lookups, 65-74ms of a page on prod, 17 October). Each distinct ACL's grants to the subject are reduced to `bool_and` per verb once, then per object across its ACLs, which is the same rule (a denial on any of its ACLs wins), so the two must agree.

`Bonfire.Boundaries.boundaries_on_objects/3` uses this one, unless `config :bonfire_boundaries, Bonfire.Boundaries, granted_verbs_strategy: :per_object` says otherwise, kept so the two can be compared on a live instance.

# `granted_verbs_query`

`granted_verbs_on_per_acl/2` or `granted_verbs_on/2`, as configured (`:granted_verbs_strategy`, default `:per_acl`; `:per_object` to compare).

# `maybe_only_verbs`

Narrows a `Summary` query to the given verbs, or leaves it alone when none are given.

# `object_boundarised`

Applies boundary checks to a query for a specific object.

## Examples

    iex> query = from(p in Post)
    iex> Bonfire.Boundaries.Queries.object_boundarised(query, current_user: user)

# `permission_probe`

A correlated subquery probing for the existence of a grant with the given `value` (`true` = permitting, `false` = denying) matching the parent row's object, the given verbs, and the subject or any circle the subject belongs to. Used in pairs by the `:direct_exists` strategy: `EXISTS(true-probe) AND NOT EXISTS(false-probe)`, which is exactly `HAVING bool_and(value)` decomposed (≥1 true and no false among matched grants), but with pure index lookups instead of a per-row aggregation over the summary shape.

# `permitted_objects`

Queries for all permitted objects for a user.

## Examples

    iex> user_id = "user123"
    iex> Bonfire.Boundaries.Queries.permitted_objects(user_id)

# `permitted_objects`

Queries for permitted objects for a user with specific verbs.

## Examples

    iex> user_id = "user123"
    iex> Bonfire.Boundaries.Queries.permitted_objects(user_id, [:read, :write])

# `permitted_subjects`

Which of these subjects (eg. circles) may do every one of these verbs on one object, each answering for itself alone: a grant to a circle counts for that circle, with no locality circle pooled in. A denial wins. Returns their ids.

## Examples

    iex> permitted_subjects(["circle1", "circle2"], ["verb1"], "object1")
    ["circle1"]

# `permitted_users`

Which of these users may do every one of these verbs on one object, each answered as a check of them alone would be: their own grants pooled with their locality circle's (`user_and_circle_ids/1`), and a denial winning. Returns the users' ids.

## Examples

    iex> permitted_users([bob, carol], [:see, :read], object_id) |> repo().all()
    [bob_id]

# `permitted_verbs_on`

Returns which of the given verbs a subject may perform on one object, as verb slugs.

Grouping by verb rather than by object is the whole point: `permitted_objects/2` groups by object, so `bool_and` there means "permitted for ALL the verbs asked about" and one denied verb drops the object entirely. Here each verb is judged on its own grant rows, so asking about `[:follow, :request]` can answer "not follow, but yes request" — which is what a caller needs to tell "you may not follow" from "you may not even ask".

Negative precedence stays in SQL (`bool_and` over the verb's rows, so any `false` grant wins) and subjects are expanded with `user_and_circle_ids/1`, so grants held by the `local` / `activity_pub` / `guest` circles count. Both are easy to get wrong when reimplementing this over `Bonfire.Boundaries.users_grants_on/2`.

## Examples

    iex> Bonfire.Boundaries.Queries.permitted_verbs_on(user, object, [:follow, :request])
    [:request]

# `query_grants_on`

Base query for every grant held on some objects, by any subject.

See `query_users_grants_on/3` for the variant scoped to one subject.

# `query_or_always_true`

The query as given when the boundary check is skipped, or a subquery that always matches when `boundarise/3` got no query (as in `exists(boundarise(…))`).

# `query_users_grants_on`

Base query for the grants a subject holds on some objects.

# `query_with_summary`

Creates a subquery to filter results based on user permissions.

Keeps the objects the user may do ALL of these verbs on (a grant of each, a denial of none), or with `{:any, verbs}` at least one of them (each verb judged on its own).

## Parameters

- `user`: The current user or their ID
- `verbs`: A list of verbs, or `{:any, verbs}`
- `query`: An initial query on `Summary` to filter objects (optional)

## Examples

    iex> user_id = "user123"
    iex> Bonfire.Boundaries.Queries.query_with_summary(user_id, [:read, :write])

# `query_with_summary`

# `skip_boundary_check?`

Checks if boundary checks should be skipped based on the provided options and object.

## Examples

    iex> Bonfire.Boundaries.Queries.skip_boundary_check?([skip_boundary_check: true])
    true

    iex> Bonfire.Boundaries.Queries.skip_boundary_check?([], %{id: "user123"})
    false

    iex> Bonfire.Boundaries.Queries.skip_boundary_check?([current_user: %{id: "user123"}], %{id: "user123"})
    true

# `verbs_from_opts`

The verbs a boundary query checks, read from `opts`.

The option is `verbs:`: a list, which means ALL of them, or `{:any, list}`, which means at least one. It defaults to `[:see]`, which is whether something may be LISTED (feeds, threads, listings); opening one object by its link asks for `[:read]`, and showing its content to whoever finds it (public search) `[:see, :read]`. A singular `verb:` is taken as `verbs: [verb]` but still errors, so its callers move to `verbs:`: it used to be ignored, which silently checked only the default. Both at once is refused, since quietly picking one would hide the mistake.

`err/2` raises in dev and test, and only logs in production.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
