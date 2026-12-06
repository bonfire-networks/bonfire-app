# `Bonfire.Me.SensitiveActions.Action`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/sensitive_actions/action.ex#L1)

Contract for sensitive actions gated by sudo verification. Adopting this behaviour is what opts a module in; request parameters can only resolve to adopters. Execution must re-authorize and defer external effects to a job.

# `context`

```elixir
@type context() :: %{
  account: %Bonfire.Data.Identity.Account{
    __meta__: term(),
    accounted: term(),
    auth_second_factor: term(),
    credential: term(),
    email: term(),
    id: term(),
    instance_admin: term(),
    settings: term(),
    shared_users: term(),
    users: term()
  },
  target_id: String.t() | nil
}
```

# `description`

```elixir
@type description() :: %{
  title: String.t(),
  description: String.t(),
  success: message()
}
```

# `message`

```elixir
@type message() :: %{title: String.t(), description: String.t()}
```

# `describe`

```elixir
@callback describe(context()) :: description()
```

Supplies localized confirmation and completion copy; may load the target read-only for display.

# `execute`

```elixir
@callback execute(context()) :: {:ok, term()} | {:error, term()}
```

Re-authorizes against freshly loaded state and queues the operation; success means queued, not completed.

# `factors`
*optional* 

```elixir
@callback factors() :: :any | {:any, pos_integer()} | :all | [atom()]
```

Code-default factor requirement; instances override it via the module's `:sudo_factors` config. Defaults to `:any` when not exported.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
