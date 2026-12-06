# `Bonfire.Mailer.Behaviour`
[🔗](https://github.com/bonfire-networks/bonfire_mailer/blob/main/lib/mailer_behaviour.ex#L1)

# `email`

```elixir
@type email() :: Swoosh.Email.t()
```

# `deliver_async`

```elixir
@callback deliver_async(email :: email()) :: {:ok, term()} | {:error, term()}
```

# `deliver_inline`

```elixir
@callback deliver_inline(email :: email()) :: {:ok, term()} | {:error, term()}
```

# `from`

```elixir
@callback from(email(), String.t() | {String.t(), String.t()}) :: email()
```

# `html_body`

```elixir
@callback html_body(email(), String.t()) :: email()
```

# `new`

```elixir
@callback new() :: email()
```

# `new`

```elixir
@callback new(term()) :: email()
```

# `subject`

```elixir
@callback subject(email(), String.t()) :: email()
```

# `text_body`

```elixir
@callback text_body(email(), String.t()) :: email()
```

# `to`

```elixir
@callback to(email(), String.t() | {String.t(), String.t()}) :: email()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
