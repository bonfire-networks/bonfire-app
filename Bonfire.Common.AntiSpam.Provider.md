# `Bonfire.Common.AntiSpam.Provider`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/anti_spam/provider.ex#L1)

Provider Behaviour for anti-spam detection.

## Supported backends

  * `Bonfire.Common.AntiSpam.Akismet` [🔗](https://akismet.com/)

Credit to https://joinmobilizon.org for the original code.

# `result`

```elixir
@type result() :: spam_result() | {:error, any()}
```

# `spam_result`

```elixir
@type spam_result() :: :ham | :spam | :discard
```

# `check_comment`

```elixir
@callback check_comment(
  comment_body :: String.t(),
  is_reply? :: boolean(),
  context :: any()
) :: result()
```

Check a comment (or microblog) details

# `check_current_user`

```elixir
@callback check_current_user(context :: any()) :: result()
```

Check an user/account's details

# `check_object`

```elixir
@callback check_object(body :: String.t(), context :: any()) :: result()
```

Check an object details (such as a blog post)

# `check_profile`

```elixir
@callback check_profile(summary :: String.t(), context :: any()) :: result()
```

Check profile info

# `ready?`

```elixir
@callback ready?() :: boolean()
```

Make sure the provider is ready

# `report_ham`

```elixir
@callback report_ham(user :: any(), text :: String.t() | nil) ::
  :ok | {:error, atom()} | {:error, HTTPoison.Response.t()}
```

# `report_spam`

```elixir
@callback report_spam(user :: any(), text :: String.t() | nil) ::
  :ok | {:error, atom()} | {:error, HTTPoison.Response.t()}
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
