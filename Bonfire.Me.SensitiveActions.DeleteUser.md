# `Bonfire.Me.SensitiveActions.DeleteUser`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/sensitive_actions/delete_user.ex#L1)

Profile deletion after sudo verification, by either of:

- the account that owns the profile (a caretaker of a shared profile doesn't qualify)
- an instance admin, for any local or remote user who is already blocked instance-wide, so a deletion is never the first moderation step; never for a user who is an instance admin themselves, whose admin role is revoked first

# `resolve_admin_target`

The user with `:admin` when the account is an instance admin and the user (local or remote) is blocked instance-wide, with `:admin_unblocked` when only the block is missing, with `:target_admin` when the user is an instance admin themselves (their role is revoked before they can be deleted, however blocked they are), else `:none`. Shared with the account-level action.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
