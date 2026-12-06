# `Bonfire.Common.AntiSpam`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/anti_spam/anti_spam.ex#L1)

Module to load the service adapter defined inside the configuration.

See `Bonfire.Common.AntiSpam.Provider`.

# `service`

```elixir
@spec service() :: module()
```

Returns the appropriate service adapter.

According to the config behind
  `config :mobilizon, Bonfire.Common.AntiSpam,
     service: Bonfire.Common.AntiSpam.Module`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
