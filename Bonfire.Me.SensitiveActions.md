# `Bonfire.Me.SensitiveActions`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/sensitive_actions/sensitive_actions.ex#L1)

Factor-based sudo: resolves opted-in action modules, computes which authentication factors an account must have fresh, and checks or stamps the session's factors map. Proof lives in the session; there is no server-side request state.

# `available_factors`

Factors this account can complete, in configured strength order. The strength order is also the universe of considered factors.

# `fresh?`

Whether every required factor is fresh in the session's factors map (stamps are unix milliseconds). Future timestamps fail closed.

# `next_challenge`

The strongest required factor not yet fresh, or :met.

# `required`

Resolves an action module's factor requirement (instance config beating its `factors/0` default) to the concrete top-n list this account must have fresh.

# `resolve`

Resolves a request-supplied module name, but only to modules that opted in by adopting the `Action` behaviour. `maybe_to_module` resolves existing atoms only, so no atoms are created.

    iex> Bonfire.Me.SensitiveActions.resolve("unknown")
    {:error, :unknown_action}

# `stamp`

Records an earned factor into the session's factors map (unix milliseconds), merging with whatever is already fresh.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
