# `Bonfire.Poll.Questions`
[🔗](https://github.com/bonfire-networks/bonfire_poll/blob/main/lib/contexts/questions.ex#L1)

# `ap_publish_activity`

Serializes a poll question as an ActivityStreams Question object and wraps in a Create/Update activity for federation.

## Parameters
- subject: who is performing the action
- verb: :create or :update
- question: poll question struct

# `ap_receive_activity`

Receives an incoming ActivityPub Question (poll) activity and creates/updates the local poll question.

## Parameters
- creator: the actor creating/updating the poll
- activity: the AP activity
- object: the AP Question object

# `base_changeset`

# `changeset`

# `closing_soon_cache_key`

Cache key for `closing_soon_widget/3`, the same for everyone signed in, and another for guests. Used by both the loader and any reset, so they can't drift.

# `closing_soon_widget`

`%{polls}` for the "Polls closing soon" widget — the open polls closing soonest, with their
choices preloaded so the full preview can render. Cached per limit for 1h, once for guests and once for everyone signed in, each loaded as that circle (`Bonfire.Boundaries.Circles.query_as_circle/1`) rather than as one user, so nobody's restricted polls reach anyone else (the widget then drops what each viewer may not see, eg. from someone they blocked), and self-busts
when most of the cached polls have already ended (so a stale list doesn't linger). Pass the
standard `:cache` opt (`cache: :refresh` busts + recomputes — the widget's manual refresh button;
the key is built once by `closing_soon_cache_key/2`). (The widget shows no vote counts; it drops
ended polls and the ones the viewer voted on when rendering.)

# `create`

# `create_simple`

# `default_voting_format`

# `end_date`

# `federation_module`

# `get_by_uri`

# `list_by`

List polls created by the user and which are in their outbox, which are not replies

# `list_closing_soon`

Polls whose voting phase is currently open, ordered by closing time
(soonest first). Useful for "closing soon" dashboard widgets.

Filters on `voting_dates[1] <= now < voting_dates[2]` so it also
excludes polls still in their proposal phase.

Preloads the creator (for attribution). Vote counts are intentionally
*not* preloaded as `object_voted` — use `vote_counts_for_questions/1`
to fetch them as a single aggregate so a popular poll doesn't load
thousands of vote rows just to be counted.

# `list_paginated`

List posts with pagination

# `options_key_for_voting_format`

Returns the ActivityPub options key (oneOf/anyOf) based on voting format

# `options_key_from_ap_data`

Detects which options key (oneOf/anyOf) exists in ActivityPub data

# `proposal_ended?`

Returns true if proposal period has ended for the poll.

# `proposal_open?`

Returns true if proposal period is currently open for the poll.

# `query`

# `query_module`

# `query_paginated`

Query posts with pagination

# `read`

# `replace_choices`

# `results_visibility_policy`

Instance-wide policy for when poll results become visible to non-owners.
Override in `config :bonfire_poll, :results_visibility`. One of:
`:after_vote` (default) · `:after_close` · `:always`.

# `results_visible?`

Single source of truth for whether a poll's results are visible to the viewer,
used by both the LiveView preview and the GraphQL resolvers (which previously
applied two slightly different rules).

The poll's owner/editor always sees results. Otherwise the instance
`results_visibility_policy/0` decides: `:always`, `:after_close` (only once
voting ends), or `:after_vote` (once the viewer has voted, or after close). A
per-poll `hide_results` always defers to close, regardless of policy.

`opts`: `:current_user`, `:viewer_voted?` (defaults `false`; a `0`-arity fun is
accepted and only called when the `:after_vote` branch needs it, so callers can
defer a "did they vote?" query), and `:ended?` / `:policy` to override the
computed close-state / instance policy (the preview passes its already-computed
values; tests pass them explicitly).

# `schema_module`

# `update_choices`

# `update_question`

# `update_question_and_choices`

# `vote_counts_for_questions`

Total vote count per question, as a single grouped SQL query.
Returns `%{question_id => count}`. Missing keys mean zero.

Delegates to `Bonfire.Poll.Votes.counts_for_questions/1` — the join
reaches across `Edge`/`Vote` schemas which belong in the Votes context.

# `voting_ended?`

Returns true if voting has ended for the poll.

# `voting_open?`

Returns true if voting is currently open for the poll.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
