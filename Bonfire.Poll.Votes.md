# `Bonfire.Poll.Votes`
[🔗](https://github.com/bonfire-networks/bonfire_poll/blob/main/lib/contexts/votes.ex#L1)

# `ap_publish_activity`

Prepares outgoing federation for a vote: one `Create` of an `Answer` per chosen option: the object's `name` is the option's text, `inReplyTo` is the Question, and it is addressed only to the poll's author (not public). Our `Answer` type is rewritten to `Note` on the wire by `ActivityPub.Federator.Transformer.prepare_outgoing/1`, per Mastodon semantics.

Called by the federation dispatcher with the question-level `Vote` edge (voter→question); the per-choice Vote edges are (re)queried here since the worker reloads the vote by id.

# `ap_receive_activity`

# `by_voter`

# `cached_voted_question_ids`

Question ids the user voted on since their list was last cached (a cache read only, never a query;
an empty set on a miss). Written by `vote/4`, read by the "Polls closing soon" widget to hide polls
the viewer already voted on.

# `calculate_average_base_score`

Returns the average base score (rounded) for a choice.

## Examples

    iex> Bonfire.Poll.Votes.calculate_average_base_score(3, 2)
    2

    iex> Bonfire.Poll.Votes.calculate_average_base_score(nil, 2)
    nil

    iex> Bonfire.Poll.Votes.calculate_average_base_score(0, 0)
    0

# `calculate_average_if_visible`

Returns the average vote weight (rounded) for a choice, gated on result
visibility. Returns nil if results are not visible.

# `calculate_if_visible`

Returns votes count or weighted total for a choice, only if the poll's results
are visible to the viewer (see `Questions.results_visible?/2` and the instance
`:results_visibility` policy).

For weighted_multiple polls, returns the sum of weights for all votes on the choice.
For other formats, returns the count of votes.
Returns nil if results are not visible.

# `calculate_total`

Sums the weights of all votes for a choice.

## Examples

    iex> Bonfire.Poll.Votes.calculate_total([%{vote_weight: 2}, %{vote_weight: 1}], 1)
    3

    iex> Bonfire.Poll.Votes.calculate_total([%{vote_weight: -1}, %{vote_weight: 2}], 2)
    0

# `count`

# `counts_for_choices`

Vote counts per CHOICE across the given question(s), as `%{choice_id => count}`, in ONE grouped query (avoids N+1 when formatting a poll's per-choice tallies, e.g. for outgoing AP federation).
Same Ranked→Edge→Vote join as `counts_for_questions/1` but grouped by the choice (`ranked.item_id`).

# `counts_for_questions`

Total vote count per question, as a single grouped SQL query.
Returns `%{question_id => count}`. Missing keys mean zero.

Joins Ranked (choices belonging to a question) → Edge (votes targeting
those choices) → Vote (filters edges to vote rows via `Vote.id == Edge.id`).

# `empty_preview_vote_state`

Empty read model for a question's poll preview vote state.

# `federation_module`

# `for_choice`

# `get`

# `get!`

# `get_average_emoji`

# `list`

# `my_votes_for_questions`

The viewer's own votes on many questions, keyed by question id (`%{question_id => %{choice_id => weight}}`), in one query; no query for a nil viewer.

# `preview_vote_state_for_question`

Vote state for a single question preview.

This keeps the preview component from deriving totals or viewer-specific
state from preloaded vote edges. Use `preview_vote_state_for_questions/2`
when rendering many polls.

# `preview_vote_state_for_questions`

Vote state for many question previews, keyed by question id.

Each value contains:

  * `:counts_by_choice_id` - aggregate vote counts, `%{choice_id => count}`
  * `:vetoed_choice_ids` - choices with at least one veto vote
  * `:my_vote_weights` - the current viewer's own votes, `%{choice_id => weight}`
  * `:score_histogram_by_choice_id` - per-choice vote-weight histogram,
    `%{vote_weight => count}` (nil key = Block/veto)
  * `:voter_count` - distinct number of people who cast any vote on the
    question (the honest denominator for "% of voters" in multi-select polls,
    where the sum of per-choice counts overcounts people who picked several)

Missing choices mean zero votes / no viewer vote.

# `put_nested_histogram`

Inserts a `count` at a `vote_weight` bucket into a 3-level histogram map
`%{question_id => %{choice_id => %{vote_weight => count}}}`, building any
missing levels on the way. The `nil` vote_weight bucket is Block/veto, kept
distinct from the `0` (Neutral) bucket.

## Examples

    iex> Bonfire.Poll.Votes.put_nested_histogram(%{}, "q1", "c1", 1, 5)
    %{"q1" => %{"c1" => %{1 => 5}}}

    iex> Bonfire.Poll.Votes.put_nested_histogram(%{"q1" => %{"c1" => %{2 => 3}}}, "q1", "c1", 1, 2)
    %{"q1" => %{"c1" => %{2 => 3, 1 => 2}}}

    iex> Bonfire.Poll.Votes.put_nested_histogram(%{"q1" => %{"c1" => %{2 => 3}}}, "q1", "c2", nil, 1)
    %{"q1" => %{"c1" => %{2 => 3}, "c2" => %{nil => 1}}}

    iex> Bonfire.Poll.Votes.put_nested_histogram(%{"q1" => %{"c1" => %{2 => 3}}}, "q2", "c3", 0, 7)
    %{"q1" => %{"c1" => %{2 => 3}}, "q2" => %{"c3" => %{0 => 7}}}

# `query`

# `query_module`

# `register_vote_choice`

# `results_visible?`

Whether a poll's results are visible to the viewer. Delegates to the single
policy in `Questions.results_visible?/2`; the `choice` arg is unused (results
visibility is a poll-level decision) but kept for the existing call sites.

The API path (unlike the UI preview) doesn't precompute `viewer_voted?`, so we
pass a lazy, request-memoized lookup: under `:after_vote` a voter sees results
just as in the UI, while closed/owner/`:always` polls never run the query.

# `schema_module`

# `scores`

# `send_vote_activity`

# `tallies_for_questions`

The tallies of many questions, keyed by question id, in two queries (the per-choice vote-weight histogram and the distinct voter count). Each value has `:counts_by_choice_id`, `:vetoed_choice_ids`, `:score_histogram_by_choice_id` and `:voter_count`, as in `preview_vote_state_for_questions/2`, without the viewer's own votes.

# `vote`

# `voted_question_ids`

The subset of `question_ids` the `voter` has cast any vote on, as a `MapSet`.
One grouped query; lets a glanceable widget show a per-poll "you've voted"
state without loading each poll's full vote model. Empty for a nil voter.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
