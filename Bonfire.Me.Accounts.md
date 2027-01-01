# `Bonfire.Me.Accounts`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/accounts/accounts.ex#L1)

An account represents a private identity within the system, and can have many User identities (see `Bonfire.Me.Accounts`). An account usually has an `Bonfire.Data.Identity.Email` and a `Bonfire.Data.Identity.Credential` user for login.

# `changeset_name`

```elixir
@type changeset_name() :: :change_password | :confirm_email | :login | :signup
```

# `account_has_password?`

Whether the account has a password set (passwordless / magic-link accounts have no credential row, so this is false for them).

# `admin_account_of?`

Whether the account of the given user is an instance admin, as `is_admin?/1` says of the user (the flag belongs to the account, so every profile of it has the powers), in one EXISTS query that loads nothing. False when the user has no account, as a remote user.

# `allow_signup?`

Checks if signup is allowed based on instance config and provided options.

## Examples

    iex> allow_signup?(%{invite: "invite_code"})
    true

# `allowed_email_domains`

The instance's allowed email domains for signup (an instance setting). Empty means no restriction. Normalised on write by the declared type `{:list, :domain}` (downcased, no leading `@`), so `email_on_allowed_domain?/1` matches however a domain was typed.

# `by_id_email_or_username`

Like `by_id_or_username/1` but also accepts an **email** (→ `{account, nil}`, account-level with no specific persona). Resolves to `{account, user_or_nil}` or `nil`. Local only (a remote `name@domain` handle, or an email with no local account, is rejected).

# `by_id_or_username`

Resolves a user id or a (`@`-optional) local username to `{account, user}`, or `nil` — the account being the owning account of that specific persona. Local only (remote/email rejected). User-resolution is delegated to `Bonfire.Me.Users.local_by_id_or_username/1`; the account is preloaded here.

# `change_email`

Changes the email for the current account.

## Examples

    > change_email(%Account{}, %{old_email: "old@example.com", email: "new@example.com"})
    {:ok, %Account{}}

    > change_email(%Account{}, %Changeset{valid?: false})
    {:error, %Changeset{}}

# `change_password`

Changes the password for the current account, and signs its users out of all their connected apps.

## Examples

    > change_password(%Account{}, %{old_password: "old", password: "new"})
    {:ok, %Account{}}

    > change_password(%Account{}, %Changeset{valid?: false})
    {:error, %Changeset{}}

# `change_password`

# `changeset`

```elixir
@spec changeset(changeset_name(), params :: map(), opts :: Keyword.t()) ::
  Ecto.Changeset.t()
```

Returns a changeset for the given changeset name and parameters.

## Examples

    > changeset(:forgot_password, %{})
    %Changeset{}

    > changeset(:login, %{email: "test@example.com", password: "secret"})
    %Changeset{}

# `check_confirm_token`

Whether an emailed token could be redeemed right now. Read-only, so a page can call it on a GET without using the token up.

Returns `:ok`, or `{:error, reason}` where reason is `:not_found`, `:expired`, `:already_confirmed`, `:no_expiry` or `:confirmation_disabled`.

# `clear_cache`

Clears cached values for testing. Call this in test setup/teardown.

# `confirm_email`

Confirms an account's email address as valid, usually by providing a confirmation token, or directly by providing an Account.

## Examples

    > confirm_email("some_token")
    {:ok, %Account{}}

    > confirm_email(%Account{})
    {:ok, %Account{}}

# `confirm_email_manually`

Confirms an account's email manually, by providing the email address. Only for internal or CLI use.

## Examples

    > confirm_email_manually("test@example.com")
    {:ok, %Account{}}

# `count`

Counts the number of accounts.

## Examples

    iex> count()
    42

# `count_profiles_of_account_of`

How many profiles the account of the given user holds (the set `enqueue_delete/1` deletes with the account), in one COUNT query that loads no rows. 0 when the user has no account, as a remote user.

# `delete`

Deletes the given account - use `enqueue_delete/1` instead.

## Examples

    iex> delete(%Account{})
    :ok

    iex> delete("some_account_id")
    :ok

# `do_signup`

# `email_address`

The email address of an account, loaded if it isn't yet, or `nil` if there is none.

# `email_for_sign_in_link`

Where a sign-in link for what someone typed in the login field goes: an email (or blank) input is returned as typed, whether or not it has an account, so the link request still answers the same for everyone and the email format check still applies; a (`@`-optional) local username resolves to its account's email, or `nil` if there is none. Never show the result to the person who typed a username, since it would reveal that account's email.

# `email_on_allowed_domain?`

Whether the email address is on an allowed domain (exact, case-insensitive).

# `enqueue_delete`

Enqueues the deletion of the given account.

## Examples

    > enqueue_delete(%Account{})
    :ok

    > enqueue_delete("some_account_id")
    :ok

# `fetch_current`

Fetches the current account by its ID, returns `{:error, :not_found}` if the ID is nil.

## Examples

    iex> fetch_current(nil)
    {:error, :not_found}

    > fetch_current("some_id")
    {:ok, %Account{id: "some_id"}}

# `get_by_email`

Returns the account by its email.

## Examples

    > get_by_email("test@example.com")
    %Account{email: "test@example.com"}

# `get_by_username`

Returns the account associated with a given username, or nil if not found.

# `get_current`

Returns the current account by its ID or nil if the ID is nil.

## Examples

    iex> get_current(nil)
    nil

    > get_current("some_id")
    %Account{id: "some_id"}

# `get_or_provision_by_email`

The account for `email`, as `{:ok, new?, account}`: the existing one, or a passwordless one provisioned for it (see `provision_passwordless_account/1`, which sends nothing).

# `instance_is_invite_only?`

Checks if the instance is invite-only.

## Examples

    > instance_is_invite_only?()
    true

# `is_admin!`

Like `is_admin?/1`, reading the same shapes (a user, an account, a context or assigns with either), but one whose admin flag isn't loaded is not answered `false`: it is an error (which raises in tests, so the caller can preload it), then the flag is loaded and answered. For checks where a wrong `false` would lock an admin out, and one query is acceptable when the caller didn't preload.

## Examples

    > is_admin!(user_with_account_loaded)
    true

# `is_admin?`

Checks if the given user or account is an admin.

## Examples

    > is_admin?(user)
    true

    > is_admin?(account)
    true

# `is_first_account?`

# `list_all_emails`

Lists all email addresses in the database along with associated user details.
Returns a list of maps containing account and user information.

## Options
- `:format` - Set to `:csv` to return a CSV string instead of list of maps

## Examples

    > list_all_emails()
    [%{account_id: "...", email: "user@example.com", username: "user", ...}]

    > list_all_emails(format: :csv)
    "account_id,email,email_confirmed,username,name,summary,account_created_at,canonical_uri\n..."

# `login`

Attempts to log in by password and either username or email.

Accepts a map of parameters or a `LoginFields` changeset.

On success, returns `{:ok, account, user}` if a username was
provided and `{:ok, account, nil}` otherwise.
On error, returns `{:error, changeset}`

## Examples

    > login(%{email: "test@example.com", password: "secret"})
    {:ok, %Account{}, nil}

    > login(%{username: "test", password: "secret"})
    {:ok, %Account{}, %User{}}

    > login(%Changeset{valid?: false})
    {:error, %Changeset{}}

# `login_valid?`

# `make_account`

# `maybe_redeem_invite`

Takes a use of the invite link signed up with, if there is one: `{:ok, data}`, or an error changeset if it doesn't work any more.

# `notify_already_registered`

Emails the owner of a confirmed account that someone tried to sign up with their address, and that they already have an account (with the login link). A signup page answers the same whether or not an address has an account, so this is how the owner finds out. Sends nothing if there is no such account, or if the address is over its email cap.

# `password_optional?`

Whether a new account may be created without a password: one coming from a sign-in service (`open_id_provider`), one provisioned for email-link sign-in (`passwordless: true`), or any signup on an instance that signs people in by email link. The signup form folds its password fields away by the same rule, and a password given anyway is still set.

# `passwordless_only?`

Whether this instance only offers passwordless (magic-link) login. Kept under the historical :bonfire_ui_me config key for compatibility.

# `preload_account`

Preloads a user's (or list of users') `accounted: :account` association. Account preloading lives in `Accounts`; user-resolution lives in `Users`.

# `prepare_signup_opts`

# `provision_passwordless_account`

Provisions a passwordless account for `email` (no credential; the person signs in by magic link and can set a password later)..

Sends no confirmation email because they get a magic link email instead; and bypasses invite links since joining using a allowed domain or Ghost integration means they're welcome.

# `redeemable_invite?`

Whether an invite (or its id) lets someone sign up to an invite-only instance. A link to a group or event does only if it also invites to the instance.

# `request_confirm_email`

Requests an email confirmation for the account.

## Examples

    > request_confirm_email(%{email: "test@example.com"})
    {:ok, :resent, %Account{}}

    > request_confirm_email(%Changeset{valid?: false})
    {:error, %Changeset{}}

# `request_forgot_password`

Requests a password reset to be sent for the account.

## Examples

    > request_forgot_password(%{email: "test@example.com"})
    {:ok, :resent, %Account{}}

# `resend_signup_confirmation`

Emails a fresh confirmation link to an address that signed up but never confirmed, in the background, so a second signup with that address is answered like a first one. Sends nothing if there is no such account, or if the address is over its email cap (`request_confirm_email/2` counts it).

# `revoke_other_sessions`

Ends every session opened up to now for this account, by recording the moment in the account's settings (which are loaded with the account on every request, so checking it costs no extra query). Returns `{:ok, unix_ms}`: the caller stores that moment as its own session's start, so the session that asked for it stays signed in.

# `satisfies_signup_credential?`

Whether a signup satisfies an active credential: the email is on an allowed domain, or it came through a trusted SSO provider. `open_id_provider` is the `{provider, cache_key}` the OAuth flow puts in opts, or nil.

# `session_revoked?`

Whether a session that started at `started_at` (unix ms from its cookie, nil for a session without one) was ended by `revoke_other_sessions/1`. Reads the account's already loaded settings: no query.

# `signup`

Signs up a new account with the given parameters.

## Examples

    > signup(%{email: "test@example.com", password: "secret"})
    {:ok, %Account{}}

    > signup(%Changeset{valid?: false})
    {:error, %Changeset{}}

# `signup_credentials_active?`

Whether any signup credential is configured (allowed domains or trusted SSO providers). When one is, a new account must satisfy one of them (see `satisfies_signup_credential?/2`), unless invited.

# `signup_domain_gate_active?`

Whether the email-domain signup gate is on (any allowed domains are configured).

# `sso_first_login?`

Whether the login page should lead with the sign-in services and fold the email login behind "Use email instead": when trusted SSO providers are the only way to create an account (no allowed email domains, since those make the email link a main signup path).

# `trusted_signup_providers`

SSO providers trusted for signup: they may create accounts without an allowed email domain. Empty means none is trusted. Accepts a list, or a map of provider => enabled (as saved by per-provider checkboxes).

# `update_is_admin`

# `validate_change_email`

Checks, without changing anything, that `params` (`"old_email"` and `"email"`) would be accepted by `change_email/3` for this account. Returns `{:ok, new_email}`, `{:error, :not_found}` when the old email is not this account's, or `{:error, changeset}`.

# `within_email_cap?`

Whether another reset, sign-in or confirmation email may go to this address now. Each recipient address gets a limited number per hour (10 by default, `:bonfire, :rate_limit, :email_address`), whoever asks for them and from wherever: the per-IP throttle can't stop many IPs flooding one inbox. Counts the call, so call it once per email to send.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
