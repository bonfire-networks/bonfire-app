# `Bonfire.Me.LoginEmailProvider`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/accounts/login_email_provider.ex#L1)

Behaviour for extensions that can recognise a login email from an external source and bootstrap a local Bonfire account+user for it.

Implement this behaviour and declare `@behaviour Bonfire.Me.LoginEmailProvider` in your module — it will be auto-discovered at startup via
`Bonfire.Common.ExtensionBehaviour`.

Called from `Bonfire.UI.Me.ForgotPasswordController.create/2` via `ensure/1` when `Accounts.get_by_email/1` returns `nil`. Providers may also implement `reconcile_account/2` to repair an externally linked, profileless local account before its magic link is issued.

Providers must NEVER raise or leak membership status to callers — the outer flow is deliberately neutral to avoid becoming an email-existence oracle.

# `ensure_account`

```elixir
@callback ensure_account(email :: String.t()) ::
  {:ok, term()} | :no_match | {:error, term()}
```

Attempts to provision a local account+user for `email` from an external
source.

Return values:

  * `{:ok, term()}` — provisioned (or already present). The caller
    re-fetches the local account and proceeds with sending the magic
    link.
  * `:no_match` — this provider does not recognise `email`. Caller
    should try the next provider.
  * `{:error, term()}` — upstream failure. Caller logs and tries the
    next provider; the error is never surfaced to the end user.

# `reconcile_account`
*optional* 

```elixir
@callback reconcile_account(email :: String.t(), account :: term()) ::
  {:ok, term()} | :no_match | {:error, term()}
```

Optionally reconciles a profileless local account with the provider's external identity.

Unlike `ensure/1`, the reconciliation dispatcher has no registration-hint side effect: the local account already exists and will receive the normal neutral magic-link response even when every provider declines.

# `app_modules`

# `ensure`

```elixir
@spec ensure(String.t()) :: {:ok, term()} | :no_match
```

Iterates all discovered providers for `email`, returning on the first
`:ok`. Returns `:no_match` if every provider declines or errors.

A registration hint is sent only when every provider explicitly returns
`:no_match`; provider failures suppress the hint so an upstream outage does
not incorrectly direct existing users to create another account.

# `modules`

```elixir
@spec modules() :: [atom()]
```

# `reconcile`

```elixir
@spec reconcile(String.t(), term()) :: {:ok, term()} | :no_match
```

Runs optional provider reconciliation for a profileless local account.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
