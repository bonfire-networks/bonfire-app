# `Bonfire.Ghost.SplitAuthorRepair`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/split_author_repair.ex#L1)

One-off repair for split Ghost author identities: on an instance where the import provisioned a separate "shell" account per author (holding the Ghost articles + staff identity) while the person also had their own active/login account, this consolidates a pair.

It moves the ghost-author profile onto the person's MAIN account (`Users.transfer_to_account/3`) and moves/merges its `Bonfire.Ghost.Identities` row there. Nothing is deleted except a redundant duplicate identity row when two must merge, because `account_id` is the identity table's primary key, we delete the conflicting row(s) and re-`link/2` a single merged row rather than repoint. 

Articles keep their `creator_id` (they stay under the ghost profile). Idempotent.

# `consolidate_identity`

Moves the `GhostIdentity` for `ghost_user` onto `main_account`, merging with any identity already there (dual staff+member, pointing `user_id` at the ghost author). Idempotent: a no-op once the row already sits on `main_account`.

# `repair_split_author`

Moves `shell_user` onto `main_account`, then reconciles its Ghost identity. Three cases:

- the shell already has a `GhostIdentity` → move/merge it onto `main_account` (`consolidate_identity`);
- the shell has NONE but IS a ghost author → pass `create_staff_id:`/`create_member_id:` (+ optional `create_ghost_email:`) to CREATE the link on `main_account` (e.g. `magdalenaberger_18`);
- the shell has no identity and no create-opts → pure co-location, returns `{:ok, :no_identity}` (a native-only duplicate profile, e.g. `magdalenaberger` dup).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
