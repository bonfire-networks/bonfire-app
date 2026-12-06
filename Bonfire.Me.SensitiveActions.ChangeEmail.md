# `Bonfire.Me.SensitiveActions.ChangeEmail`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/sensitive_actions/change_email.ex#L1)

Changing the account's email address after recent verification, so a signed-in session that merely was left open or borrowed cannot swap the address (the first step of taking an account over by resetting its password). The `target_id` is the new address. The account's other sessions end once it is changed.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
