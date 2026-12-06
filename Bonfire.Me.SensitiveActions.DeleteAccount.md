# `Bonfire.Me.SensitiveActions.DeleteAccount`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/sensitive_actions/delete_account.ex#L1)

Account deletion after explicit, recently verified confirmation, by either of:

- the account itself (no `target_id`)
- an instance admin, for the account of a `target_id` profile that is blocked instance-wide: the account's other profiles go with it, blocked or not; never when the account is an instance admin's, whose admin role is revoked first

---

*Consult [api-reference.md](api-reference.md) for complete listing*
