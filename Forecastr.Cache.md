# `Forecastr.Cache`
[🔗](https://github.com/bonfire-networks/forecastr/blob/main/lib/forecastr/cache.ex#L1)

"Proxy" module for different caches

# `get`

```elixir
@spec get(:today, String.t()) :: map() | nil
@spec get(:next_days, String.t()) :: map() | nil
```

# `set`

```elixir
@spec set(:today, String.t(), map()) :: :ok
@spec set(:next_days, String.t(), map()) :: :ok
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
