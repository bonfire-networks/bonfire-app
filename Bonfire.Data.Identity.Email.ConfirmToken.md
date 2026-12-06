# `Bonfire.Data.Identity.Email.ConfirmToken`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/email_confirm_token.ex#L1)

Ecto type for the emailed confirm, sign-in and reset token. The value that goes to the database is `"sha256:" <> hash`, so a read of the table (backup, SQL injection, replica) doesn't yield working links. The struct returned by an insert or update still holds the plain token (to put in the email), while a loaded row holds the stored value.

Every dump hashes, including a value that already looks hashed, so presenting a stored value as a token never matches. Tokens stored before hashing was introduced have no prefix: see `legacy?/1` and `Bonfire.Me.Accounts.Queries.by_confirm_token/1`, which still find them by their plain value until they expire.

# `embed_as`

# `equal?`

# `hash`

The value stored for a plain token.

# `legacy?`

Whether a stored value is a plain, not hashed, token.

# `prefix`

The prefix that tells a hashed stored value from a plain legacy one.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
