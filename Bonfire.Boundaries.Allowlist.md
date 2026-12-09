# `Bonfire.Boundaries.Allowlist`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/allowlist.ex#L1)

Generic circle-based allowlist checks for users and instances.

Mirrors `Bonfire.Boundaries.Blocks` but for `:allow_them` stereotype circles.
Does NOT handle AP-specific types (`Peered`, `ActivityPub.Actor`) — callers in
`Bonfire.Federate.ActivityPub.Instances` and `Peered` resolve those before calling here.

# `allow`

Add a subject to an allowlist: the acting `current_user`'s own, or with `scope: :instance_wide` the instance's, which takes `:block` on the instance, as its settings tab declares (`Bonfire.UI.Boundaries.AllowlistLive`) and as instance-wide blocks do. A caller with nobody acting is refused unless it names a system path with `skip_boundary_check: true`. A user struct given instead of `opts` acts for themselves.

# `allowlisted_by_users_subset`

Batch pair of `is_allowlisted_per_user?/2`: returns `%{user_id => MapSet(subject_ids)}` for which of
`subjects` are in each user's per-user `:allow_them` circles. One `encircle` query per user (built
once, not per-recipient). Used by `BoundariesMRF.filter/2` (`opts[:resolved][:allowlisted_by_user]`).

# `circle`

The allowlist circle for the given scope (there is only one `[:allow_them]` circle per scope), or nil if it doesn't exist yet.

# `instance_wide_allowlisted_subset`

Batch pair of `is_allowlisted_instance_wide?/2`: given many `subjects`, returns a `MapSet` of those
that ARE in an instance-wide `:allow_them` circle, in a single query. Used by `BoundariesMRF.filter/2`
to pre-resolve the whole candidate set (put in `opts[:resolved][:allowlisted_ids]`).

# `is_allowlisted?`

Check whether a subject is in an allowlist circle, instance-wide and/or per-user.

Accepts any subject that `Circles.is_encircled_by?` understands (ID, struct, `%Circle{}`).

# `is_allowlisted_instance_wide?`

Check whether a subject is in an instance-wide `:allow_them` circle.

Prefers a set pre-resolved for the whole candidate set (`opts[:resolved][:allowlisted_ids]`, built
by `BoundariesMRF.filter/2`) to avoid per-subject n+1; falls back to a single query otherwise.

# `is_allowlisted_per_user?`

Check whether a subject is in any of the given user(s)' per-user `:allow_them` circles.

Prefers a `%{user_id => MapSet(subject_ids)}` pre-resolved for the whole candidate+user set
(`opts[:resolved][:allowlisted_by_user]`, built by `BoundariesMRF.filter/2`) to avoid per-subject
n+1; falls back to a single query otherwise.

# `list`

List subjects in allowlist circles for the given scope.

# `list_members`

The members (people and instances) of the allowlist for the given scope. `opts` are passed to `Circles.list_members/2`.

# `unallow`

Remove a subject from an allowlist. Takes the same `opts` as `allow/2`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
