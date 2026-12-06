# `Bonfire.Files.Media.Queries`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/media_queries.ex#L2)

# `aggregated_by_activities`

Media, one row each, with the activities that reach them, as a query for the caller to run with its repo (`bonfire_social` builds its media feeds on it, as `bonfire_files` is an optional dependency there).

`qualifying_activities_query` selects the activities as `%{id: activity_id, object_id: ...}` (and any metrics the caller adds). The media are bound as `:main_object` and the activities as `:per_media_subquery`, grouped by media, with the virtual fields `object_count` and `newest_activity_id` selected.

# `candidate_ids`

The ids of the media (bound as `:media`) that meet `condition` (a dynamic), newest first by default, as a query for the caller to run with its repo.

Options: `:limit` (required), `:offset`, `:order` (`:asc` or `:desc`, the order the ids are scanned in) and `:after_id`, which leaves out the media up to that id in that order.

# `duplicate_remote_copies`

Each copy of a remote media but the earliest of its AP id (`metadata.json_ld.id`), as `%{id: id, ap_id: ap_id}`: a window over the media that hold one, rather than a lookup of the others for each. Used by the data migration that removes the duplicates.

# `earliest_id_by_ap_id`

The id of the earliest media (the lowest id) that holds the given AP id in `metadata.json_ld.id`, as a query for the caller to run with its repo.

# `filter`

Filter the query according to arbitrary criteria

# `query`

# `query`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
