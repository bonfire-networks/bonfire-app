# `Bonfire.Me.Mails`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/mails/mails.ex#L1)

Transactional emails: signup confirm, password reset, magic-link sign-in.
Uses `Phoenix.Swoosh` with a shared MJML template.

# `already_registered`

Builds the email sent to the owner of an account when someone signs up with their address: they already have an account, here is where to log in. `login_url` is the instance's login page.

# `confirm_email`

Sends a confirmation email based on the specified action.

## Parameters

  - `account`: The `%Account{}` struct for the user.
  - `opts`: Options including `:confirm_action`, which determines the type of email to send.

## Examples

    iex> Bonfire.Me.Mails.confirm_email(%Account{})
    # sends signup confirmation

    iex> Bonfire.Me.Mails.confirm_email(%Account{}, confirm_action: :forgot_password)

# `forgot_password`

Sends a password reset email.

# `log_link?`

Whether the full link of an email is written to the log: only while mail is sent directly (no mail backend), where it may never arrive and the log is the way to get it, and not in tests unless asked (`PHX_SERVER=yes`). With a mail backend, a live link in the logs would let whoever reads them sign in as the person it was sent to.

# `login_link`

Sends a passwordless magic-link sign-in email.

Used when an account is provisioned or requests a login via a flow that
doesn't involve setting a password (e.g. gated mode). Shares the same
confirm-token plumbing as `forgot_password/1` but with its own subject
and template that frames the link as a sign-in, not a reset.

# `mailer`

# `registration_hint`

Builds a "how to get access" email for an unrecognised address in gated-login mode.

Reuses the standard CTA-button template; `confirm_url` points to the instance's
`external_signup_url` rather than a confirm token.

# `render_body`

# `signup_confirm_email`

Sends a confirmation email for user signup.

## Parameters

  - `account`: The `%Account{}` struct for the user.
  - `opts`: Options including `:redirect_uri` for deep-linking back to mobile apps after confirmation.

# `test_email`

Builds the email an admin sends themselves to check that this instance can send email. Uses the template of the confirmation email, as that is the one new people need to receive.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
