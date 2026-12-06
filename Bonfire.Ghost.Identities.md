# `Bonfire.Ghost.Identities`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/identities/identities.ex#L1)

Persistent Ghost↔Bonfire identity links (the `bonfire_ghost_identity` table).

Email used to be the only join key between Ghost and Bonfire, so any change to it (in Ghost, in Bonfire, or a mere case difference) forked a second local identity, and the fork then captured attribution of subsequent article imports. This table makes the link explicit and stable, one row per person:

- `account_id` — the local account (primary key; the identity anchor)
- `user_id` — the author/attribution profile, once known
- `ghost_staff_id` + `ghost_member_id` — Ghost keeps staff and members as separate entities with separate ID spaces, and the same human can be both; holding both on one row keeps them converged on one account
- `ghost_email` — the last email seen from Ghost, so sync can tell "Ghost changed the email" (follow it) apart from "the person changed their Bonfire email" (respect it, as the link is ID-based and survives either way)

Resolution is id-first with email as fallback; every provisioning path calls `link/2` so identities provisioned before this table get their ids backfilled on the next touch.

# `get_by_account`

The identity row for a local account (or anything with its ID), or nil.

# `get_by_member_id`

The identity row for a Ghost member ID, or nil.

# `get_by_staff_id`

The identity row for a Ghost staff ID, or nil.

# `link`

Upserts the identity row for an account, attaching whichever of
`staff_id:`, `member_id:`, `user:`, `ghost_email:` are known (non-nil).

Never clears an already-set column — account-only re-provisioning (e.g. the
backfill) must not disconnect the author profile linked at import or
`/create-user` time. Returns `{:error, changeset}` if a Ghost ID is already
linked to a DIFFERENT account (partial unique indexes) — resolution is
id-first, so that indicates a logic error upstream or a repair-in-progress.

# `load_account`

Loads the row's account (with current preloads), or nil if it no longer exists.

# `staff_user`

The mapped local user for a Ghost staff ID, if one is linked and still exists.

# `usernames_by_ghost_id`

Maps each given Ghost id to the `@username` of its linked Bonfire profile, for the
subset that have created one. `kind` is `:member` or `:staff` (they occupy separate
columns). Ids with only an account (no profile yet) are simply absent from the result.

Batched — one identity query plus one user query regardless of list length — so the
settings page can annotate a whole page of members without an N+1.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
