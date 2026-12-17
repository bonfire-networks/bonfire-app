# `Bonfire.Social.BulkDelete`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/bulk_delete.ex#L1)

Deletes many of a user's activities at once, selected with the same filters as a feed.

`selection_filters/3` is the only place that builds the filters, so a preview of them as a feed, `count/3` and `page/4` all agree on what gets deleted. `delete_activity/3` deletes one selected activity through the checked function for its verb.

Two scopes exist. `:own`: the subject is the current user, and only verbs in the allowlist are selected. `:remote`: an instance admin prunes old remote posts that nobody local cares about, and nothing is sent to other instances.

# `count`

The number of activities `selection_filters/3` selects, or `{:error, _}` if the filters are refused.

Limitations: it counts with `FeedLoader.count/2`, so it is as expensive as the feed query itself, and it counts activities, not distinct objects.

# `delete_activity`

Deletes the object of one selected activity, checking that `current_user` may.

Takes a row of `page/4` (or the activity inside it). The `:scope` option (default `:own`) says whose activities are deleted: for `:own` the activity's subject must be `current_user`; for `:remote` it is not checked, as `selection_filters/3` only selects other instances' posts, and `current_user` must be allowed to delete on the instance. `current_user` is required. Other `opts` (such as `skip_federation: true`) are passed to the delete. For a `:create` or `:reply` activity it calls `Bonfire.Social.Objects.delete/2`, which checks the `:delete` permission, and there is no way to skip that check.

Limitations: a verb with no entry here (anything but `:create` and `:reply`) returns `{:error, _}`, and the activity needs its `:verb` and `:object` loaded (as `page/4` gives them). To delete an object outside a bulk run, call `Bonfire.Social.Objects.delete/2` directly.

# `enqueue`

Queues a `Bonfire.Social.BulkDeleteWorker` job that deletes what `selection_filters/3` selects: `{:ok, job}`, or `{:error, _}` (and nothing queued) when the scope or the filters are refused, so the job never starts with filters it would have to drop.

Options: `:federate` (default `true`): when `false`, the deletions are not sent to other instances. It makes no difference for `:remote`, which never sends anything, as the posts are other instances' own.

Limitations: only `:own` and `:remote` are supported; the filters are stored in the job as given and checked again when it runs, so what is deleted is what matches then, not what matched now. The user is not asked to confirm: the caller must do that. To delete one object right away, use `Bonfire.Social.Objects.delete/2`.

# `page`

One page of the activities to delete, oldest first: `{:ok, %{edges: rows, page_info: page_info}}`. Each row is a feed row, so its activity, with the verb and object preloaded, is `row.activity`.

Options: `:limit` (the page size, default 100, or config `[Bonfire.Social.BulkDelete, :page_size]`) and `:after` (the `page_info.end_cursor` of the previous page, which is `nil` on the last page). Deleting the rows of a page does not disturb the cursor of the next, so a caller may delete as it pages.

Limitations: each page is read with the current user's permissions, so activities the user may not see are not paged. An alternative that shows the same rows newest first is the preview: `FeedLoader.feed_filtered(:custom, filters, current_user: user)` on `selection_filters/3`.

# `remote_defaults`

The keep rules that `selection_filters(:remote, ...)` applies when `filters` leave a key out: `%{exclude_interacted: [:local], exclude_threads: [:local], exclude_followed_by: [:local]}`. An empty list (the editor's "Nobody") is not left out: it switches that rule off. `visibility` is not here: it is always forced to `[:public]`.

# `remote_older_than_days`

The age in days that the `:remote` scope selects older than when `time_limit_before` is not given: config `[Bonfire.Social.BulkDelete, :remote_older_than_days]`, default 180 (6 months). Limitations: it is separate from the ActivityPub pruner's own `remote_post_retention_days`, so changing one does not change the other.

# `selection_filters`

Builds the filters that select what a bulk delete touches: `{:ok, %FeedFilters{}}`, or `{:error, _}`.

For the `:own` scope the subject is forced to `current_user`, whatever `filters` say, and `activity_types` is intersected with the allowed verbs (`[:create, :reply]`, or all of them if none are asked for). A request for only other verbs, or filters that do not validate, is an error.

The feed's default exclusions are cleared, so that e.g. replies are selected too, but messages stay out.

For the `:remote` scope (old copies of other instances' posts), `current_user` must be allowed to delete on the instance (`can?(user, :delete, :instance)`, the check `Objects.delete/2` makes), else it is an error. The filters are then forced to `origin: [:remote]` (a submitted list of instances narrows it to them; a `:local` entry is an error, so the selection cannot widen to local posts), `activity_types: [:create]`, a remote object (`objects: [:remote]`, a second safety net judging the object's own `Peered` row, at the cost of one probe per row; a submitted `objects` is replaced), a remote creator (`creators: [:remote]`, a safety net: the object needs a `Created` row whose creator has a `Peered` row, so a local object that landed in a remote bucket, or one with no `Created` row, is never selected; a `creators` in `filters` is replaced, `exclude_creators` still narrows), `visibility: [:public]` (only the public buckets, so no DMs, followers-only or custom-boundary posts; a submitted `visibility` is replaced), and, as defaults only (see `remote_defaults/0`), the keep rules for what locals care about (`exclude_interacted`, `exclude_threads`, `exclude_followed_by`, each `[:local]`). A default applies when the key is absent from `filters`; a submitted value is kept, and an empty list switches that rule off. `time_limit_before` defaults to config `[Bonfire.Social.BulkDelete, :remote_older_than_days]` (180, see `remote_older_than_days/0`; separate from the ActivityPub pruner's own `remote_post_retention_days`) when not given. Other filters (object types, time range, hashtags, specific instances...) only narrow what is selected.

Limitations: switching a keep rule off widens what is deleted, up to a post a local person liked, took part in a thread of, or follows the author of, and the deletion cannot be undone. Still forced for `:remote`, whatever `filters` say: `origin` (remote only), `activity_types: [:create]`, `creators: [:remote]`, `objects: [:remote]` and `visibility: [:public]` (so custom-boundary posts cannot be pruned). Only `:own` and `:remote` are supported, and `current_user` must be a user (not just an id). A remote DM is never selected (it is written to its addressee's inbox only), and neither is a boost or a like (only `:create`). For the rows or the number selected, use `page/4` or `count/3` rather than loading with these filters directly, which would not set the sort and cursor that `page/4` needs.

# `stored_filters`

The filters as a job or a signed link stores them: what the user asked for, with nothing the filters default to. An empty list is dropped, except for the keys of `remote_defaults/0`, where it means "off" and dropping it would bring the default back. Limitations: for those keys `[]` is stored for the `:own` scope too, where it changes nothing.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
