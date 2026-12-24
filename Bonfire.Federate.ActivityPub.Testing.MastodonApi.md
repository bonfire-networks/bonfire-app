# `Bonfire.Federate.ActivityPub.Testing.MastodonApi`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/testing/mastodon_api.ex#L3)

A small client for acting as a person on a remote server that speaks the Mastodon-compatible API (Mastodon, GoToSocial, Akkoma, Pleroma, Sharkey, Firefish, Mitra), for the live account tests: look an account up, follow it, read the timelines, post and delete.

A client is built from a base URL and an access token. `from_env/1` reads them from `LIVE_TEST_<NAME>_URL` and `LIVE_TEST_<NAME>_TOKEN` (`.env` is git-ignored, so that is where they belong), and gives `nil` when either is unset, so a test can skip itself. The token needs the `read`, `write` and `follow` scopes.

Every call returns `{:ok, decoded_json}`, or `{:error, {status, body}}` for a refusal so a failing run says why, or `{:error, reason}` when the request never got an answer.

# `t`

```elixir
@type t() :: %Bonfire.Federate.ActivityPub.Testing.MastodonApi{
  base: String.t(),
  token: String.t()
}
```

# `account_statuses`

The statuses of an account, newest first. Options: `:limit` (default 40).

# `delete_status`

# `entries_showing`

The home-timeline entries that show the post `ap_id` as a post in the group (`shows_post?/3`): `[]` when it is not there, `nil` on a failed read, so `Interop.await/2` tries again.

# `follow`

# `from_env`

The client for `LIVE_TEST_<NAME>_URL` and `LIVE_TEST_<NAME>_TOKEN`, or `nil` if either is not set.

# `home_timeline`

The home timeline, newest first. Options: `:limit` (default 40).

# `new`

A client for `base_url`, acting as the owner of `token`.

# `post_status`

Posts a status. Options: `:in_reply_to_id`, `:visibility` (default `"public"`), `:spoiler_text`, `:quoted_status_id` and `:quote_approval_policy` (`"public"`, `"followers"` or `"nobody"`; both are for Mastodon 4.5+ quotes).

# `relationship`

The relationship of the token's account with `account_id` (is it following, is it waiting for approval).

# `resolve_account`

Finds the account for `handle` (`@name@host`, `name@host`, or its URL), making the server fetch it from its home if it does not know it yet (`resolve=true`). Another account the search returns along with it is not taken for it: no match is `{:error, :not_found}`.

# `resolve_status`

Finds the status for a post's `uri` (its ActivityPub id), making the server fetch it from its home if it does not know it yet (`resolve=true`). Another status the search returns along with it is not taken for it: no match is `{:error, :not_found}`.

# `revoke_quote`

Removes the account's own status from the status that quotes it (Mastodon 4.5+), by both statuses' ids on this server.

# `shown_post`

The post itself: inside the boost when the timeline entry is one, else the entry.

# `shows_post?`

Whether a home timeline `entry` is the post `ap_id` as a follower of the group `group_url` sees it. Servers differ: most show a boost by the group, while one that files a relayed post under the group itself (Mitra) shows the post as its author's status with a `group` field. Both count; a post with no group, or in another one, does not.

# `shows_status_text?`

Whether the home timeline holds the status with this AP id (`uri`) with `text` in its content; `false` when it does not, or on a failed read, so `Interop.await/2` tries again. For a post that is not in a group (`shows_text?/4` is for one that is).

# `shows_text?`

Whether the home timeline shows the post `ap_id` in the group with `text` in its content; `false` on a failed read, so `Interop.await/2` tries again.

# `status`

# `status_context`

# `timeline_dump`

What the home timeline holds, for a failure message: who posted each status, its URI, what it boosts, and the group it is filed in. A server that shows a post some other way than as a boost shows up here.

# `unfollow`

# `verify_credentials`

The token's own account (its `acct`, `url`, `id`), for a test that needs to say who it is acting as.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
