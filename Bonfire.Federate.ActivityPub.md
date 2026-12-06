# `Bonfire.Federate.ActivityPub`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/integration.ex#L4)

An extension for [Bonfire](https://bonfire.cafe/) that handles:

- Extensible/configurable tools for translating Bonfire data to/from ActivityStreams
- Bonfire Adapter for the [ActivityPub federation library ](https://github.com/bonfire-networks/activity_pub)

## Testing

There are unit tests both in this repo, and in the activity_pub lib, but they can't cover every possible federation case, so manual testing with e.g. `curl -H "Accept: application/activity+json" -v "http://localhost:4001/pub/actors/my_username" | jq '.'` and by trying out federation flows between instances of Bonfire and other ActivityPub implementation is a must. 

## Handy commands

## Copyright and License

Copyright (c) 2020 Bonfire Contributors

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with this program.  If not, see <https://www.gnu.org/licenses/>.

# `allowlist_only?`

Returns `true` if the subject is in allowlist-only mode.

# `disable`

# `do_not_federate_user_ids`

# `federating?`

Returns `true` if federation is enabled (open or allowlist-only), `nil` for manual/paused mode, `false` if disabled.

# `federating_default?`

# `federation_allowed?`

Returns `true` if the given subject (actor, Peered, URI, etc.) can federate, checking:
- federation is not disabled
- not blocked (blocks always win)
- if in allowlist-only mode, also allowlisted

Pass `federation_mode:` in opts (pre-computed by MRF) to skip the Settings lookup.
Pass `block_types:` to scope the block check (`:ghost`, `:silence`, `:any`).

# `federation_mode`

Returns the federation mode for the given subject (or instance if nil).

- `true` — open federation
- `:allowlist_only` — only federate with allowlisted domains/actors
- `false` — federation disabled

Accepts `opts[:federation_mode]` as a pre-computed shortcut (used by MRF to avoid
repeated Settings lookups per actor in a single filter pass).

# `filter_federation_allowed`

Keeps those of `subjects` that `federation_allowed?/2` allows with the same `opts`, eg. the followers a post fans out to.

What `federation_allowed?/2` looks up for each subject is looked up once for all of them: the acting user and the federation mode, the subjects' `Peered` records, their instances' circles, and which of those subjects and instances are blocked. Each subject is then checked by `federation_allowed?/2` itself, which reads these from `opts[:resolved]`, so the rules are the same ones. Anything not looked up here (a subject that is not an `ActivityPub.Actor`, or the per-user allowlist in allowlist-only mode) is still queried per subject.

# `interaction_allowed?`

Whether `subject` (the acting current user) could FEDERATE an interaction (follow, reply, like,
boost, DM, mention) with `target`. `target` may be a user/character or an object (post/activity)
— `is_local?/2` and `federation_allowed?/2` both resolve the relevant peered/creator internally,
so callers pass whichever they have (for a post, pass its author/subject when known). Accounts
for the effective federation mode: a LOCAL target is always federatable (no federation needed); a
REMOTE target only when federation is open, or — under allowlist-only — when allowlisted. See #647.

Cheapest check first: the cached `federation_mode` short-circuits the whole branch under open
federation (no per-target Peered lookup), and the computed `mode` is threaded into
`federation_allowed?` so it isn't looked up twice.

# `repo`

# `set_allowlist_only`

Set allowlist-only mode. Writes to the existing `federating` / `user_federating` key as `:allowlist_only`.

# `set_federating`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
