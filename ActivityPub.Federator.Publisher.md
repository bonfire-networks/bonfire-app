# `ActivityPub.Federator.Publisher`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/publisher.ex#L3)

Defines the contract used by federation implementations to publish messages to
their peers.
# TODO: why not use `APPublisher` directly instead?

# `gather_webfinger_links`

```elixir
@callback gather_webfinger_links(Map.t()) :: list()
```

Gathers links used by an outgoing federation module for WebFinger output.

# `is_representable?`

```elixir
@callback is_representable?(Map.t()) :: boolean()
```

Determine whether an activity can be relayed using the federation module.

# `publish`

```elixir
@callback publish(Map.t(), Map.t()) :: :ok | {:error, any()}
```

Relays an activity to all specified peers.

# `publish_one`

```elixir
@callback publish_one(Map.t()) :: {:ok, Map.t()} | {:error, any()}
```

Relays an activity to a specified peer, determined by the parameters.  The
parameters used are controlled by the federation module.

# `enqueue_one`

Enqueue publishing a single activity.

# `gather_webfinger_links`

```elixir
@spec gather_webfinger_links(Map.t()) :: list()
```

# `publish`

```elixir
@spec publish(Map.t(), Map.t(), keyword()) :: :ok
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
