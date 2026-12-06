# `Bonfire.Mailer.Checker`
[🔗](https://github.com/bonfire-networks/bonfire_mailer/blob/main/lib/checker.ex#L2)

Functions for checking the validity of email addresses and domains

# `error_reason`

```elixir
@type error_reason() :: :format | :mx
```

# `validate_domain`

```elixir
@spec validate_domain(domain :: binary()) :: :ok | {:error, error_reason()}
```

Checks whether an email domain name is valid, returns a reason if not.

This function first checks if the domain matches a valid domain format using a regex.
If the format is valid, it then performs the same checks as `validate_email/1` on a test email address.

## Parameters

  - domain: The domain to validate as a binary string.

## Returns

  - `:ok` if the domain is valid.
  - `{:error, :format}` if the domain format is invalid.
  - `{:error, :mx}` if the domain has no valid MX records.

## Examples

    iex> Bonfire.Mailer.Checker.validate_domain("example.com")
    :ok

    iex> Bonfire.Mailer.Checker.validate_domain("invalid-domain")
    {:error, :format}

    iex> Bonfire.Mailer.Checker.validate_domain("nonexistent-domain.com")
    {:error, :mx}

# `validate_email`

```elixir
@spec validate_email(email :: binary()) :: :ok | {:error, error_reason()}
```

Checks whether an email address is valid, returns a reason if not.

This function can perform two types of checks:
1. Format check: Ensures the email address has a valid format.
2. MX record check: Verifies the existence of MX records for the email domain.

The checks are enabled by default but can be disabled with `check_format: false` and `check_mx: false` on the `:bonfire_mailer` configuration.

## Parameters

  - email: The email address to validate as a binary string.

## Returns

  - `:ok` if the email is valid.
  - `{:error, :format}` if the email format is invalid.
  - `{:error, :mx}` if the email domain has no valid MX records.

## Examples

    iex> Bonfire.Mailer.Checker.validate_email("user@example.com")
    :ok

    iex> Bonfire.Mailer.Checker.validate_email("invalid-email")
    {:error, :format}

    iex> Bonfire.Mailer.Checker.validate_email("user@nonexistent-domain.com")
    {:error, :mx}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
