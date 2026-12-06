# `Bonfire.Data.Identity.Email`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/email.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.Email{
  __meta__: Ecto.Schema.Metadata.t(),
  account: Ecto.Schema.belongs_to(Bonfire.Data.Identity.Account.t()) | nil,
  confirm_token: Bonfire.Data.Identity.Email.ConfirmToken.t() | nil,
  confirm_until: DateTime.t() | nil,
  confirmed_at: DateTime.t() | nil,
  email_address: String.t() | nil,
  id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `email_address` (`String.t() | nil`)
- `confirm_token` (`Bonfire.Data.Identity.Email.ConfirmToken.t() | nil`)
- `confirm_until` (`DateTime.t() | nil`)
- `confirmed_at` (`DateTime.t() | nil`)
- `account` (`Ecto.Schema.belongs_to(Bonfire.Data.Identity.Account.t()) | nil`)

# `changeset`

Options:
  email_regex: Regexp.t (default very minimal validation)
  must_confirm?: bool (default true)

# `confirm`

Changeset function. Marks the user's email as confirmed and removes
their confirmation token.

# `default_email_regex`

# `delete`

# `get`

# `may_confirm?`

Whether the emailed token could be used right now (see `token_state/2`).

# `may_request_confirm_email?`

Checks whether the user should be able to request a confirm email

# `put`

# `put_token`

Changeset function. Unconditionally sets the user as unconfirmed,
generates a confirmation token and puts an expiry on it determined
by the `:confirm_duration` config key (default one day).

# `redeem`

Changeset function. Marks the email as confirmed by redeeming its emailed token. Unlike `confirm/1`, it keeps the token for a short grace period, set by the `:confirm_grace` config key as `{count, unit}` (default five minutes). Within it, the same link works again, so a mail scanner, a double click or a refresh using the link first doesn't lock the person out. `token_state/2` reports `:already_confirmed` once the grace period is over.

# `should_request_or_refresh?`

Checks whether the user should request a new confirmation token or refresh it. A confirmed email always gets a fresh token: whatever token it still holds is in its grace period (see `redeem/1`), and a new link needs one with a full lifetime.

# `token_state`

Where an emailed token stands right now. Returns `:fresh` (not used yet), `:redeemed` (used, still within its grace period, see `redeem/1`), or `{:error, reason}` where reason is `:already_confirmed`, `:no_expiry`, `:confirmation_disabled` or `:expired`.

Reset and sign-in links pass a `:confirm_action` and work whether or not the instance requires confirmation of new accounts, so for them `:confirmation_disabled` doesn't apply.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
